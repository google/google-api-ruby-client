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

require 'google/apis/merchantapi_reports_v1/service.rb'
require 'google/apis/merchantapi_reports_v1/classes.rb'
require 'google/apis/merchantapi_reports_v1/representations.rb'
require 'google/apis/merchantapi_reports_v1/gem_version.rb'

module Google
  module Apis
    # Merchant API
    #
    # Merchant API is the primary way merchants and partners send product, inventory,
    # and pricing updates to Merchant Center. Its suite of specialized sub-APIs
    # helps merchants grow across Google with promotions, loyalty, order tracking,
    # issue resolution, and competitive insights.
    #
    # @see https://developers.google.com/merchant/api
    module MerchantapiReportsV1
      # Version of the Merchant API this client connects to.
      # This is NOT the gem version.
      VERSION = 'ReportsV1'

      # Manage your product listings and accounts for Google Shopping
      AUTH_CONTENT = 'https://www.googleapis.com/auth/content'
    end
  end
end
