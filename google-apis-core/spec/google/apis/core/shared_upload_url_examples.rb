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

RSpec.shared_examples 'upload URL scheme validation' do
  it 'should not expose verify_upload_url_scheme as a public method' do
    expect(described_class.public_instance_methods(true)).not_to include(:verify_upload_url_scheme)
  end

  context 'when https start returns an http upload URL' do
    let(:downgraded_url) { 'http://upload.example.com/session' }

    before(:example) do
      stub_request(:post, start_url)
        .to_return(headers: start_response_headers(downgraded_url), body: '')
      stub_request(follow_up_method, downgraded_url)
        .to_return(headers: final_response_headers, body: 'OK')
    end

    it 'should raise ClientError without retrying or contacting the http URL' do
      expect(command.options.retries).to be > 0
      expect { command.execute(client) }
        .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
      expect(a_request(:post, start_url)).to have_been_made.once
      expect(a_request(follow_up_method, downgraded_url)).not_to have_been_made
    end
  end

  context 'when https start omits the upload URL header' do
    before(:example) do
      stub_request(:post, start_url)
        .to_return(headers: start_response_headers(nil), body: '')
    end

    it 'should raise ClientError without retrying or making a follow-up request' do
      expect(command.options.retries).to be > 0
      expect { command.execute(client) }
        .to raise_error(Google::Apis::ClientError, 'Upload URL missing')
      expect(a_request(:post, start_url)).to have_been_made.once
      expect(a_request(:any, /.*/)).to have_been_made.once
    end
  end

  context 'when http start omits the upload URL header' do
    let(:command) { build_upload_command(emulator_command_url) }

    before(:example) do
      stub_request(:post, emulator_start_url)
        .to_return(headers: start_response_headers(nil), body: '')
    end

    it 'should raise ClientError without retrying or making a follow-up request' do
      expect(command.options.retries).to be > 0
      expect { command.execute(client) }
        .to raise_error(Google::Apis::ClientError, 'Upload URL missing')
      expect(a_request(:post, emulator_start_url)).to have_been_made.once
      expect(a_request(:any, /.*/)).to have_been_made.once
    end
  end

  context 'when start returns retriable 500 with an http upload URL' do
    let(:downgraded_url) { 'http://upload.example.com/session-bad' }
    let(:retry_session_url) { 'https://www.googleapis.com/upload/session-ok' }

    before(:example) do
      command.options.base_interval = 0
      command.options.max_interval = 0
      stub_request(:post, start_url)
        .to_return(status: [500, 'Server error'], headers: start_response_headers(downgraded_url))
        .to_return(headers: start_response_headers(retry_session_url), body: '')
      stub_request(follow_up_method, downgraded_url)
        .to_return(headers: final_response_headers, body: 'WRONG')
      stub_request(follow_up_method, retry_session_url)
        .to_return(headers: final_response_headers, body: 'OK')
    end

    it 'should raise ServerError rather than masking 500 as ClientError' do
      command.options.retries = 0
      expect { command.execute(client) }.to raise_error(Google::Apis::ServerError)
      expect(a_request(follow_up_method, downgraded_url)).not_to have_been_made
    end

    it 'should retry start cleanly and complete over https' do
      command.options.retries = 1
      expect(command.execute(client)).to eq('OK')
      expect(a_request(:post, start_url)).to have_been_made.twice
      expect(a_request(follow_up_method, downgraded_url)).not_to have_been_made
      expect(a_request(follow_up_method, retry_session_url).with(body: 'Hello world')).to have_been_made.once
    end
  end

  context 'when https start returns an invalid or non-https upload URL' do
    [
      'HTTP://upload.example.com/session',
      'ftp://upload.example.com/session',
      '//other.host/upload',
      '/relative/path',
      '',
      'https:/no-host',
      'https://[invalid/upload'
    ].each do |invalid_url|
      it "should reject #{invalid_url.inspect} with ClientError" do
        stub_request(:post, start_url)
          .to_return(headers: start_response_headers(invalid_url), body: '')
        expect { command.execute(client) }
          .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
        expect(a_request(:post, start_url)).to have_been_made.once
      end
    end

    it 'should reject a query containing control characters in process_response' do
      command.prepare!
      headers = start_response_headers("https://upload.example.com/session?a=1\r\nb=2")
      expect { command.process_response(200, headers, '') }
        .to raise_error(Google::Apis::ClientError, 'Upload URL must be a valid https URL')
    end
  end

  context 'when https start returns an uppercase HTTPS upload URL' do
    let(:uppercase_url) { 'HTTPS://other.example.com/upload?UploadId=AbC' }
    let(:normalized_url) { 'https://other.example.com/upload?UploadId=AbC' }

    before(:example) do
      stub_request(:post, start_url)
        .to_return(headers: start_response_headers(uppercase_url), body: '')
      stub_request(follow_up_method, normalized_url)
        .to_return(headers: final_response_headers, body: 'OK')
    end

    it 'should normalize the scheme to lowercase while preserving query case' do
      expect(command.execute(client)).to eq('OK')
      expect(a_request(follow_up_method, normalized_url).with(body: 'Hello world')).to have_been_made.once
    end
  end

  context 'when https start returns a cross-host https upload URL' do
    let(:other_host_url) { 'https://other.example.com/upload' }

    before(:example) do
      stub_request(:post, start_url)
        .to_return(headers: start_response_headers(other_host_url), body: '')
      stub_request(follow_up_method, other_host_url)
        .to_return(headers: final_response_headers, body: 'OK')
    end

    it 'should allow cross-host https upload URLs' do
      expect(command.execute(client)).to eq('OK')
      expect(a_request(follow_up_method, other_host_url).with(body: 'Hello world')).to have_been_made.once
    end
  end

  context 'when final response includes a non-https or relative upload URL header' do
    let(:session_url) { 'https://www.googleapis.com/upload/session-1' }

    ['http://upload.example.com/done', '/relative/done'].each do |final_url|
      it "should succeed without rejecting #{final_url.inspect}" do
        stub_request(:post, start_url)
          .to_return(headers: start_response_headers(session_url), body: '')
        stub_request(follow_up_method, session_url)
          .to_return(headers: final_response_headers(final_url), body: 'OK')

        expect(command.execute(client)).to eq('OK')
        expect(a_request(follow_up_method, session_url).with(body: 'Hello world')).to have_been_made.once
      end
    end
  end

  context 'when initiated over http against a local emulator' do
    let(:emulator_session_url) { 'http://localhost:9000/session' }
    let(:command) { build_upload_command(emulator_command_url) }

    before(:example) do
      stub_request(:post, emulator_start_url)
        .to_return(headers: start_response_headers(emulator_session_url), body: '')
      stub_request(follow_up_method, emulator_session_url)
        .to_return(headers: final_response_headers, body: 'OK')
    end

    it 'should allow http upload URLs' do
      expect(command.execute(client)).to eq('OK')
      expect(a_request(follow_up_method, emulator_session_url).with(body: 'Hello world')).to have_been_made.once
    end
  end
end
