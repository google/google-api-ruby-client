# Copyright 2020 Google LLC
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

require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'
require 'google/apis/core/hashable'
require 'google/apis/errors'

module Google
  module Apis
    module MerchantapiReportsV1
      # Merchant API
      #
      # Merchant API is the primary way merchants and partners send product, inventory,
      #  and pricing updates to Merchant Center. Its suite of specialized sub-APIs
      #  helps merchants grow across Google with promotions, loyalty, order tracking,
      #  issue resolution, and competitive insights.
      #
      # @example
      #    require 'google/apis/merchantapi_reports_v1'
      #
      #    Merchantapi = Google::Apis::MerchantapiReportsV1 # Alias the module
      #    service = Merchantapi::MerchantService.new
      #
      # @see https://developers.google.com/merchant/api
      class MerchantService < Google::Apis::Core::BaseService
        DEFAULT_ENDPOINT_TEMPLATE = "https://merchantapi.$UNIVERSE_DOMAIN$/"

        # @return [String]
        #  API key. Your API key identifies your project and provides you with API access,
        #  quota, and reports. Required unless you provide an OAuth 2.0 token.
        attr_accessor :key

        # @return [String]
        #  Available to use for quota purposes for server-side applications. Can be any
        #  arbitrary string assigned to a user, but should not exceed 40 characters.
        attr_accessor :quota_user

        def initialize
          super(DEFAULT_ENDPOINT_TEMPLATE, '',
                client_name: 'google-apis-merchantapi_reports_v1',
                client_version: Google::Apis::MerchantapiReportsV1::GEM_VERSION)
          @batch_path = 'batch'
        end
        
        # Retrieves a report defined by a search query. The response might contain fewer
        # rows than specified by `page_size`. Rely on `next_page_token` to determine if
        # there are more rows to be requested. Executing this method requires the
        # Performance and insights (`PERFORMANCE_REPORTING`) or admin (`ADMIN`) access
        # right. For more information, see [Get started](https://developers.google.com/
        # merchant/api/guides/reports/get-started), [Use Merchant Center Query Language](
        # https://developers.google.com/merchant/api/guides/reports/query-language), and
        # [Paginate query results](https://developers.google.com/merchant/api/guides/
        # reports/paging).
        # @param [String] parent
        #   Required. Id of the account making the call. Must be a standalone account or a
        #   subaccount of an advanced account. Format: accounts/`account`
        # @param [Google::Apis::MerchantapiReportsV1::SearchRequest] search_request_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::MerchantapiReportsV1::SearchResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::MerchantapiReportsV1::SearchResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def search_report(parent, search_request_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'reports/v1/{+parent}/reports:search', options)
          command.request_representation = Google::Apis::MerchantapiReportsV1::SearchRequest::Representation
          command.request_object = search_request_object
          command.response_representation = Google::Apis::MerchantapiReportsV1::SearchResponse::Representation
          command.response_class = Google::Apis::MerchantapiReportsV1::SearchResponse
          command.params['parent'] = parent unless parent.nil?
          command.query['fields'] = fields unless fields.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
          execute_or_queue_command(command, &block)
        end

        protected

        def apply_command_defaults(command)
          command.query['key'] = key unless key.nil?
          command.query['quotaUser'] = quota_user unless quota_user.nil?
        end
      end
    end
  end
end
