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
    module PolicytroubleshooterV3
      # Policy Troubleshooter API
      #
      # 
      #
      # @example
      #    require 'google/apis/policytroubleshooter_v3'
      #
      #    Policytroubleshooter = Google::Apis::PolicytroubleshooterV3 # Alias the module
      #    service = Policytroubleshooter::PolicyTroubleshooterService.new
      #
      # @see https://cloud.google.com/iam/
      class PolicyTroubleshooterService < Google::Apis::Core::BaseService
        DEFAULT_ENDPOINT_TEMPLATE = "https://policytroubleshooter.$UNIVERSE_DOMAIN$/"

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
                client_name: 'google-apis-policytroubleshooter_v3',
                client_version: Google::Apis::PolicytroubleshooterV3::GEM_VERSION)
          @batch_path = 'batch'
        end
        
        # Checks whether a principal has a specific permission for a specific resource,
        # and explains why the principal does or doesn't have that permission. # IAM
        # Permissions Policy Troubleshooter analyzes a principal's access based on the
        # policies that the caller has permission to view: - **Allow policies:**
        # Requires `..getIamPolicy` on the target resource specified in `access_tuple.
        # full_resource_name` and on its ancestor resources (for example, `
        # resourcemanager.projects.getIamPolicy` or `resourcemanager.organizations.
        # getIamPolicy`). These permissions are included in the Security Reviewer role (`
        # roles/iam.securityReviewer`). If the role binding contains certain elements (
        # such as custom roles, conditions, service account principal sets, or Google
        # Groups), additional read permissions may be required. - **Deny policies:**
        # Requires `iam.denypolicies.get` and `iam.denypolicies.list` on the target
        # resource and its ancestor resources. These permissions are included in the
        # Deny Reviewer role (`roles/iam.denyReviewer`). - **Principal access boundary (
        # PAB) policies:** Requires `iam.principalaccessboundarypolicies.get` on the
        # organization whose principal set includes the principal. This permission is
        # included in the Principal Access Boundary Policy Viewer role (`roles/iam.
        # principalAccessBoundaryViewer`). Also requires organization-level permissions
        # to view policy bindings for relevant principal sets. These permissions have
        # the form `..searchPolicyBindings`, where `` is the principal set and `` is the
        # service that owns the principal set (for example, `resourcemanager.projects.
        # searchPolicyBindings` or `iam.workforcePools.searchPolicyBindings`). For more
        # information, see [Required permissions for Policy Troubleshooter](https://
        # cloud.google.com/policy-intelligence/docs/troubleshoot-access#required-
        # permissions).
        # @param [Google::Apis::PolicytroubleshooterV3::GoogleCloudPolicytroubleshooterIamV3TroubleshootIamPolicyRequest] google_cloud_policytroubleshooter_iam_v3_troubleshoot_iam_policy_request_object
        # @param [String] fields
        #   Selector specifying which fields to include in a partial response.
        # @param [String] quota_user
        #   Available to use for quota purposes for server-side applications. Can be any
        #   arbitrary string assigned to a user, but should not exceed 40 characters.
        # @param [Google::Apis::RequestOptions] options
        #   Request-specific options
        #
        # @yield [result, err] Result & error if block supplied
        # @yieldparam result [Google::Apis::PolicytroubleshooterV3::GoogleCloudPolicytroubleshooterIamV3TroubleshootIamPolicyResponse] parsed result object
        # @yieldparam err [StandardError] error object if request failed
        #
        # @return [Google::Apis::PolicytroubleshooterV3::GoogleCloudPolicytroubleshooterIamV3TroubleshootIamPolicyResponse]
        #
        # @raise [Google::Apis::ServerError] An error occurred on the server and the request can be retried
        # @raise [Google::Apis::ClientError] The request is invalid and should not be retried without modification
        # @raise [Google::Apis::AuthorizationError] Authorization is required
        def troubleshoot_iam(google_cloud_policytroubleshooter_iam_v3_troubleshoot_iam_policy_request_object = nil, fields: nil, quota_user: nil, options: nil, &block)
          command = make_simple_command(:post, 'v3/iam:troubleshoot', options)
          command.request_representation = Google::Apis::PolicytroubleshooterV3::GoogleCloudPolicytroubleshooterIamV3TroubleshootIamPolicyRequest::Representation
          command.request_object = google_cloud_policytroubleshooter_iam_v3_troubleshoot_iam_policy_request_object
          command.response_representation = Google::Apis::PolicytroubleshooterV3::GoogleCloudPolicytroubleshooterIamV3TroubleshootIamPolicyResponse::Representation
          command.response_class = Google::Apis::PolicytroubleshooterV3::GoogleCloudPolicytroubleshooterIamV3TroubleshootIamPolicyResponse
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
