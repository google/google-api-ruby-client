# Copyright 2026 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

require 'spec_helper'
require 'socket'
require 'stringio'
require 'google/apis/core/api_command'
require 'google/apis/core/download'
require 'google/apis/core/http_command'
require 'google/apis/core/storage_download'
require 'google/apis/core/storage_upload'

RSpec.describe 'Two-origin loopback HTTP redirect handling' do
  RecordedLoopbackRequest = Struct.new(:method, :path, :headers, :body, keyword_init: true)

  class LoopbackHttpServer
    RESPONSE_REASONS = {
      200 => 'OK',
      301 => 'Moved Permanently',
      302 => 'Found',
      303 => 'See Other',
      304 => 'Not Modified',
      307 => 'Temporary Redirect',
      308 => 'Permanent Redirect'
    }.freeze

    attr_reader :base_url

    def initialize(&handler)
      @handler = handler
      @mutex = Mutex.new
      @requests = []
      @active_sockets = []
      @closed = false
      @server = TCPServer.new('127.0.0.1', 0)
      @port = @server.addr[1]
      @base_url = "http://127.0.0.1:#{@port}"
      @accept_thread = Thread.new { accept_loop }
    end

    def requests
      @mutex.synchronize { @requests.dup }
    end

    def close
      sockets = nil
      @mutex.synchronize do
        return if @closed

        @closed = true
        sockets = @active_sockets.dup
      end

      begin
        @server.close unless @server.closed?
      rescue IOError
        nil
      end

      sockets.each do |sock|
        begin
          sock.close unless sock.closed?
        rescue IOError
          nil
        end
      end

      return unless @accept_thread

      return if @accept_thread.join(2)

      @accept_thread.kill
      @accept_thread.join(1)
    end

    private

    def accept_loop
      loop do
        break if closed?

        socket = @server.accept
        socket.binmode
        @mutex.synchronize { @active_sockets << socket }
        handle_client(socket)
      rescue IOError, SystemCallError
        break if closed?
      end
    end

    def closed?
      @mutex.synchronize { @closed }
    end

    def handle_client(socket)
      request = read_request(socket)
      return unless request

      @mutex.synchronize { @requests << request }
      status, headers, body = @handler.call(request)
      write_response(socket, status, headers || {}, body)
    rescue IOError, Errno::ECONNRESET, Errno::EPIPE
      nil
    ensure
      @mutex.synchronize { @active_sockets.delete(socket) }
      begin
        socket.close unless socket.closed?
      rescue IOError
        nil
      end
    end

    def read_request(socket)
      request_line = socket.gets("\r\n")
      return nil unless request_line

      method, target, = request_line.strip.split(' ', 3)
      headers = {}
      while (line = socket.gets("\r\n"))
        break if line == "\r\n"

        name, value = line.split(':', 2)
        next unless name && value

        headers[name.strip.downcase] = value.strip
      end

      body = if headers['transfer-encoding']&.downcase&.include?('chunked')
               read_chunked_body(socket)
             elsif headers['content-length']
               length = headers['content-length'].to_i
               length > 0 ? socket.read(length).to_s : +''
             else
               +''
             end

      RecordedLoopbackRequest.new(method: method, path: target, headers: headers, body: body)
    end

    def read_chunked_body(socket)
      out = +''
      loop do
        size_line = socket.gets("\r\n")
        break unless size_line

        chunk_size = size_line.strip.split(';', 2).first.to_i(16)
        break if chunk_size <= 0

        out << socket.read(chunk_size).to_s
        socket.read(2) # trailing CRLF
      end
      while (trailer = socket.gets("\r\n"))
        break if trailer == "\r\n"
      end
      out
    end

    def write_response(socket, status, headers, body)
      payload = body.to_s
      reason = RESPONSE_REASONS.fetch(status, 'OK')
      socket.write("HTTP/1.1 #{status} #{reason}\r\n")
      headers.each do |name, value|
        socket.write("#{name}: #{value}\r\n")
      end
      socket.write("Content-Length: #{payload.bytesize}\r\n") unless status == 304
      socket.write("Connection: close\r\n")
      socket.write("\r\n")
      socket.write(payload) unless status == 304 || payload.empty?
      socket.flush
    end
  end

  around(:example) do |example|
    cfg = WebMock::Config.instance
    saved_webmock = {
      allow_net_connect: cfg.allow_net_connect,
      allow_localhost: cfg.allow_localhost,
      allow: cfg.allow,
      net_http_connect_on_start: cfg.net_http_connect_on_start
    }
    saved_ignore_env_proxy = Faraday.ignore_env_proxy
    begin
      Faraday.ignore_env_proxy = true
      WebMock.disable_net_connect!(allow_localhost: true)
      example.run
    ensure
      Faraday.ignore_env_proxy = saved_ignore_env_proxy
      cfg.allow_net_connect = saved_webmock[:allow_net_connect]
      cfg.allow_localhost = saved_webmock[:allow_localhost]
      cfg.allow = saved_webmock[:allow]
      cfg.net_http_connect_on_start = saved_webmock[:net_http_connect_on_start]
    end
  end

  def build_service(base_url)
    Google::Apis::Core::BaseService.new("#{base_url}/", '')
  end

  def attach_credentials(command)
    command.options.authorization = 'loopback-token'
    command.options.retries = 2
    command.header['X-Goog-Api-Key'] = 'loopback-api-key'
    command.header['X-Goog-User-Project'] = 'loopback-project'
    command.header['X-Goog-Encryption-Key'] = 'loopback-enc-key'
  end

  def assert_credentials_present(headers)
    expect(headers['authorization']).to eq('Bearer loopback-token')
    expect(headers['x-goog-api-key']).to eq('loopback-api-key')
    expect(headers['x-goog-user-project']).to eq('loopback-project')
    expect(headers['x-goog-encryption-key']).to eq('loopback-enc-key')
  end

  def assert_sanitized_redirect_error(err, status_code, origin_b_url, html_marker)
    expect(err).to be_a(Google::Apis::RedirectError)
    expect(err.status_code).to eq(status_code)
    expect(err.message).to eq("Unexpected redirect (HTTP #{status_code})")
    expect(err.message).not_to include(origin_b_url)
    expect(err.message).not_to include('Location')
    expect(err.message).not_to include(html_marker)
    expect(err.message).not_to include('loopback-token')
    expect(err.message).not_to include('loopback-api-key')
    expect(err.message).not_to include('loopback-enc-key')
  end

  redirect_status_codes = [301, 302, 303, 307, 308].freeze

  describe 'default client behavior across two origins' do
    redirect_status_codes.each do |status_code|
      it "does not follow or retry HTTP #{status_code} on GET ApiCommand" do
        origin_b = LoopbackHttpServer.new do
          [200, { 'Content-Type' => 'application/json' }, '{"ok":true}']
        end
        origin_a = LoopbackHttpServer.new do
          [
            status_code,
            { 'Location' => "#{origin_b.base_url}/target", 'Content-Type' => 'text/html' },
            "<html>Redirecting to #{origin_b.base_url}/target</html>"
          ]
        end

        begin
          service = build_service(origin_a.base_url)
          command = Google::Apis::Core::ApiCommand.new(:get, "#{origin_a.base_url}/items")
          attach_credentials(command)

          captured_error = nil
          begin
            command.execute(service.client)
          rescue Google::Apis::RedirectError => e
            captured_error = e
          end

          assert_sanitized_redirect_error(captured_error, status_code, origin_b.base_url, '<html>')
          expect(captured_error.header['location']).to eq("#{origin_b.base_url}/target")
          expect(origin_a.requests.size).to eq(1)
          assert_credentials_present(origin_a.requests.first.headers)
          expect(origin_b.requests).to be_empty
        ensure
          origin_a&.close
          origin_b&.close
        end
      end

      it "does not follow or retry HTTP #{status_code} on POST ApiCommand with JSON body" do
        origin_b = LoopbackHttpServer.new do
          [200, { 'Content-Type' => 'application/json' }, '{"ok":true}']
        end
        origin_a = LoopbackHttpServer.new do
          [
            status_code,
            { 'Location' => "#{origin_b.base_url}/target", 'Content-Type' => 'text/html' },
            "<html>Redirecting to #{origin_b.base_url}/target</html>"
          ]
        end

        begin
          service = build_service(origin_a.base_url)
          command = Google::Apis::Core::ApiCommand.new(
            :post,
            "#{origin_a.base_url}/items",
            body: '{"item":"alpha"}'
          )
          command.header['Content-Type'] = 'application/json'
          attach_credentials(command)

          captured_error = nil
          begin
            command.execute(service.client)
          rescue Google::Apis::RedirectError => e
            captured_error = e
          end

          assert_sanitized_redirect_error(captured_error, status_code, origin_b.base_url, '<html>')
          expect(origin_a.requests.size).to eq(1)
          expect(origin_a.requests.first.method).to eq('POST')
          expect(origin_a.requests.first.body).to eq('{"item":"alpha"}')
          assert_credentials_present(origin_a.requests.first.headers)
          expect(origin_b.requests).to be_empty
        ensure
          origin_a&.close
          origin_b&.close
        end
      end

      it "raises RedirectError and writes 0 bytes for HTTP #{status_code} on DownloadCommand" do
        origin_b = LoopbackHttpServer.new do
          [200, { 'Content-Type' => 'application/octet-stream' }, 'target-payload']
        end
        origin_a = LoopbackHttpServer.new do
          [
            status_code,
            { 'Location' => "#{origin_b.base_url}/download.bin", 'Content-Type' => 'text/html' },
            "<html>Redirecting to #{origin_b.base_url}/download.bin</html>"
          ]
        end

        begin
          service = build_service(origin_a.base_url)
          dest = StringIO.new(+'')
          command = Google::Apis::Core::DownloadCommand.new(:get, "#{origin_a.base_url}/download")
          command.download_dest = dest
          attach_credentials(command)

          captured_error = nil
          begin
            command.execute(service.client)
          rescue Google::Apis::RedirectError => e
            captured_error = e
          end

          assert_sanitized_redirect_error(captured_error, status_code, origin_b.base_url, '<html>')
          expect(dest.string).to be_empty
          expect(origin_a.requests.size).to eq(1)
          expect(origin_b.requests).to be_empty
        ensure
          origin_a&.close
          origin_b&.close
        end
      end

      it "raises RedirectError and writes 0 bytes for HTTP #{status_code} on StorageDownloadCommand" do
        origin_b = LoopbackHttpServer.new do
          [200, { 'Content-Type' => 'application/octet-stream' }, 'target-payload']
        end
        origin_a = LoopbackHttpServer.new do
          [
            status_code,
            { 'Location' => "#{origin_b.base_url}/object.bin", 'Content-Type' => 'text/html' },
            "<html>Redirecting to #{origin_b.base_url}/object.bin</html>"
          ]
        end

        begin
          service = build_service(origin_a.base_url)
          dest = StringIO.new(+'')
          command = Google::Apis::Core::StorageDownloadCommand.new(:get, "#{origin_a.base_url}/object")
          command.download_dest = dest
          attach_credentials(command)

          captured_error = nil
          begin
            command.execute(service.client)
          rescue Google::Apis::RedirectError => e
            captured_error = e
          end

          assert_sanitized_redirect_error(captured_error, status_code, origin_b.base_url, '<html>')
          expect(dest.string).to be_empty
          expect(origin_a.requests.size).to eq(1)
          expect(origin_b.requests).to be_empty
        ensure
          origin_a&.close
          origin_b&.close
        end
      end
    end

    it 'does not parse retriable JSON error payloads on HTTP 302' do
      origin_b = LoopbackHttpServer.new { [200, {}, 'unused'] }
      json_body = '{"error":{"errors":[{"reason":"rateLimitExceeded","message":"Rate limit exceeded"}],"code":403}}'
      origin_a = LoopbackHttpServer.new do
        [302, { 'Location' => "#{origin_b.base_url}/target", 'Content-Type' => 'application/json' }, json_body]
      end

      begin
        service = build_service(origin_a.base_url)
        command = Google::Apis::Core::ApiCommand.new(:get, "#{origin_a.base_url}/items")
        attach_credentials(command)

        captured_error = nil
        begin
          command.execute(service.client)
        rescue Google::Apis::RedirectError => e
          captured_error = e
        end

        assert_sanitized_redirect_error(captured_error, 302, origin_b.base_url, 'rateLimitExceeded')
        expect(origin_a.requests.size).to eq(1)
        expect(origin_b.requests).to be_empty
      ensure
        origin_a&.close
        origin_b&.close
      end
    end

    it 'preserves ClientError without retry on HTTP 304 Not Modified' do
      origin_b = LoopbackHttpServer.new { [200, {}, 'unused'] }
      origin_a = LoopbackHttpServer.new do
        [304, { 'Location' => "#{origin_b.base_url}/unused" }, '']
      end

      begin
        service = build_service(origin_a.base_url)
        command = Google::Apis::Core::ApiCommand.new(:get, "#{origin_a.base_url}/items")
        command.options.retries = 2

        expect { command.execute(service.client) }.to raise_error(Google::Apis::ClientError)
        expect(origin_a.requests.size).to eq(1)
        expect(origin_b.requests).to be_empty
      ensure
        origin_a&.close
        origin_b&.close
      end
    end

    it 'does not follow same-origin relative Location redirects by default' do
      origin_a = LoopbackHttpServer.new do |req|
        if req.path == '/items'
          [302, { 'Location' => '/other' }, 'redirect']
        else
          [200, {}, 'unexpected']
        end
      end

      begin
        service = build_service(origin_a.base_url)
        command = Google::Apis::Core::ApiCommand.new(:get, "#{origin_a.base_url}/items")
        attach_credentials(command)

        expect { command.execute(service.client) }
          .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 302)')
        expect(origin_a.requests.size).to eq(1)
      ensure
        origin_a&.close
      end
    end

    it 'continues accepting 308 Resume Incomplete on StorageUploadCommand while rejecting 302 and initiation 308' do
      origin_b = LoopbackHttpServer.new { [200, {}, 'unexpected'] }
      origin_a = nil
      origin_a = LoopbackHttpServer.new do |req|
        if req.method == 'POST' && req.path == '/upload?uploadType=resumable'
          [200, { 'Location' => "#{origin_a.base_url}/session" }, '']
        elsif req.method == 'PUT' && req.path == '/session' && req.headers['content-range'] == 'bytes 0-4/10'
          [308, {}, '']
        elsif req.method == 'PUT' && req.path == '/session' && req.headers['content-range'] == 'bytes 5-9/10'
          [200, { 'Content-Type' => 'application/json' }, '{"done":true}']
        elsif req.method == 'POST' && req.path == '/redirect-init?uploadType=resumable'
          [302, { 'Location' => "#{origin_b.base_url}/session" }, 'redirect']
        elsif req.method == 'POST' && req.path == '/redirect-init-308?uploadType=resumable'
          [308, { 'Location' => "#{origin_b.base_url}/session" }, 'redirect']
        elsif req.method == 'POST' && req.path == '/redirect-chunk?uploadType=resumable'
          [200, { 'Location' => "#{origin_a.base_url}/chunk-302-session" }, '']
        elsif req.method == 'PUT' && req.path == '/chunk-302-session'
          [302, { 'Location' => "#{origin_b.base_url}/session" }, 'redirect']
        else
          [404, {}, 'not found']
        end
      end

      begin
        service = build_service(origin_a.base_url)

        upload_cmd = Google::Apis::Core::StorageUploadCommand.new(:post, "#{origin_a.base_url}/upload")
        upload_cmd.upload_source = StringIO.new(+'0123456789')
        upload_cmd.upload_content_type = 'text/plain'
        upload_cmd.options.upload_chunk_size = 5
        expect(upload_cmd.execute(service.client)).to eq('{"done":true}')
        expect(origin_a.requests.size).to eq(3)
        expect(origin_b.requests).to be_empty

        redirect_cmd = Google::Apis::Core::StorageUploadCommand.new(:post, "#{origin_a.base_url}/redirect-init")
        redirect_cmd.upload_source = StringIO.new(+'0123456789')
        redirect_cmd.upload_content_type = 'text/plain'
        redirect_cmd.options.retries = 2
        expect { redirect_cmd.execute(service.client) }
          .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 302)')
        expect(origin_a.requests.size).to eq(4)

        init_308_cmd = Google::Apis::Core::StorageUploadCommand.new(:post, "#{origin_a.base_url}/redirect-init-308")
        init_308_cmd.upload_source = StringIO.new(+'0123456789')
        init_308_cmd.upload_content_type = 'text/plain'
        init_308_cmd.options.retries = 2
        expect { init_308_cmd.execute(service.client) }
          .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 308)')
        expect(origin_a.requests.size).to eq(5)

        chunk_302_cmd = Google::Apis::Core::StorageUploadCommand.new(:post, "#{origin_a.base_url}/redirect-chunk")
        chunk_302_cmd.upload_source = StringIO.new(+'0123456789')
        chunk_302_cmd.upload_content_type = 'text/plain'
        chunk_302_cmd.options.upload_chunk_size = 5
        chunk_302_cmd.options.retries = 2
        expect { chunk_302_cmd.execute(service.client) }
          .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 302)')
        expect(origin_a.requests.size).to eq(7)
        expect(origin_b.requests).to be_empty
      ensure
        origin_a&.close
        origin_b&.close
      end
    end
  end

  describe 'opt-in redirect following across two origins' do
    it 'follows valid redirect when configured before first request' do
      origin_b = LoopbackHttpServer.new do
        [200, { 'Content-Type' => 'text/plain' }, 'followed-ok']
      end
      origin_a = LoopbackHttpServer.new do
        [302, { 'Location' => "#{origin_b.base_url}/target" }, 'redirecting']
      end

      begin
        service = build_service(origin_a.base_url)
        service.client.response :follow_redirects_google_apis_core, limit: 5

        command = Google::Apis::Core::ApiCommand.new(:get, "#{origin_a.base_url}/items")
        attach_credentials(command)

        result = command.execute(service.client)
        expect(result).to eq('followed-ok')
        expect(origin_a.requests.size).to eq(1)
        expect(origin_b.requests.size).to eq(1)
        assert_credentials_present(origin_a.requests.first.headers)
      ensure
        origin_a&.close
        origin_b&.close
      end
    end

    it 'still refuses 308 redirects on ApiCommand even when opt-in redirect following is enabled' do
      origin_b = LoopbackHttpServer.new do
        [200, { 'Content-Type' => 'text/plain' }, 'should-not-reach']
      end
      origin_a = LoopbackHttpServer.new do
        [308, { 'Location' => "#{origin_b.base_url}/target" }, 'permanent']
      end

      begin
        service = build_service(origin_a.base_url)
        service.client.response :follow_redirects_google_apis_core, limit: 5

        command = Google::Apis::Core::ApiCommand.new(:get, "#{origin_a.base_url}/items")
        attach_credentials(command)

        expect { command.execute(service.client) }
          .to raise_error(Google::Apis::RedirectError, 'Unexpected redirect (HTTP 308)')
        expect(origin_a.requests.size).to eq(1)
        expect(origin_b.requests).to be_empty
      ensure
        origin_a&.close
        origin_b&.close
      end
    end
  end
end
