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

require 'date'
require 'google/apis/core/base_service'
require 'google/apis/core/json_representation'
require 'google/apis/core/hashable'
require 'google/apis/errors'

module Google
  module Apis
    module TravelimpactmodelV1
      
      # Input definition for the ComputeDetailedFlightEmissions request.
      class ComputeDetailedFlightEmissionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. Direct flights to return emission estimates for.
        # Corresponds to the JSON property `flights`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Flight>]
        attr_accessor :flights
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flights = args[:flights] if args.key?(:flights)
        end
      end
      
      # Output definition for the ComputeDetailedFlightEmissions response.
      class ComputeDetailedFlightEmissionsResponse
        include Google::Apis::Core::Hashable
      
        # List of flight legs with emission estimates.
        # Corresponds to the JSON property `flightsWithDetailedEmissions`
        # @return [Array<Google::Apis::TravelimpactmodelV1::FlightWithDetailedEmissions>]
        attr_accessor :flights_with_detailed_emissions
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flights_with_detailed_emissions = args[:flights_with_detailed_emissions] if args.key?(:flights_with_detailed_emissions)
          @model_version = args[:model_version] if args.key?(:model_version)
        end
      end
      
      # Input definition for the ComputeFlightEmissions request.
      class ComputeFlightEmissionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. Direct flights to return emission estimates for.
        # Corresponds to the JSON property `flights`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Flight>]
        attr_accessor :flights
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flights = args[:flights] if args.key?(:flights)
        end
      end
      
      # Output definition for the ComputeFlightEmissions response.
      class ComputeFlightEmissionsResponse
        include Google::Apis::Core::Hashable
      
        # List of flight legs with emission estimates.
        # Corresponds to the JSON property `flightEmissions`
        # @return [Array<Google::Apis::TravelimpactmodelV1::FlightWithEmissions>]
        attr_accessor :flight_emissions
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flight_emissions = args[:flight_emissions] if args.key?(:flight_emissions)
          @model_version = args[:model_version] if args.key?(:model_version)
        end
      end
      
      # Input definition for the ComputeScope3DetailedFlightEmissions request.
      class ComputeScope3DetailedFlightEmissionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. Flights to return detailed emission estimates for.
        # Corresponds to the JSON property `flights`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Scope3FlightSegment>]
        attr_accessor :flights
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flights = args[:flights] if args.key?(:flights)
          @model_version = args[:model_version] if args.key?(:model_version)
        end
      end
      
      # Output definition for the ComputeScope3DetailedFlightEmissions response.
      class ComputeScope3DetailedFlightEmissionsResponse
        include Google::Apis::Core::Hashable
      
        # List of flight segments with detailed emission estimates.
        # Corresponds to the JSON property `flightsDetailedEmissions`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Scope3FlightWithDetailedEmissions>]
        attr_accessor :flights_detailed_emissions
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flights_detailed_emissions = args[:flights_detailed_emissions] if args.key?(:flights_detailed_emissions)
          @model_version = args[:model_version] if args.key?(:model_version)
        end
      end
      
      # A list of flight segments to request the Scope 3 emissions for.
      class ComputeScope3FlightEmissionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. Flights to return emission estimates for.
        # Corresponds to the JSON property `flights`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Scope3FlightSegment>]
        attr_accessor :flights
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flights = args[:flights] if args.key?(:flights)
          @model_version = args[:model_version] if args.key?(:model_version)
        end
      end
      
      # A list of flights with Scope 3 emission estimates.
      class ComputeScope3FlightEmissionsResponse
        include Google::Apis::Core::Hashable
      
        # List of flight segments with emission estimates.
        # Corresponds to the JSON property `flightEmissions`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Scope3FlightEmissions>]
        attr_accessor :flight_emissions
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flight_emissions = args[:flight_emissions] if args.key?(:flight_emissions)
          @model_version = args[:model_version] if args.key?(:model_version)
        end
      end
      
      # A list of pair of airports (markets) to request the typical emissions for.
      class ComputeTypicalFlightEmissionsRequest
        include Google::Apis::Core::Hashable
      
        # Required. Request the typical flight emissions estimates for this market pair.
        # A maximum of 1000 markets can be requested.
        # Corresponds to the JSON property `markets`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Market>]
        attr_accessor :markets
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @markets = args[:markets] if args.key?(:markets)
        end
      end
      
      # The response includes the emissions but also the model version.
      class ComputeTypicalFlightEmissionsResponse
        include Google::Apis::Core::Hashable
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        # Market's Typical Flight Emissions requested.
        # Corresponds to the JSON property `typicalFlightEmissions`
        # @return [Array<Google::Apis::TravelimpactmodelV1::TypicalFlightEmissions>]
        attr_accessor :typical_flight_emissions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @model_version = args[:model_version] if args.key?(:model_version)
          @typical_flight_emissions = args[:typical_flight_emissions] if args.key?(:typical_flight_emissions)
        end
      end
      
      # Represents a whole or partial calendar date, such as a birthday. The time of
      # day and time zone are either specified elsewhere or are insignificant. The
      # date is relative to the Gregorian Calendar. This can represent one of the
      # following: * A full date, with non-zero year, month, and day values. * A month
      # and day, with a zero year (for example, an anniversary). * A year on its own,
      # with a zero month and a zero day. * A year and month, with a zero day (for
      # example, a credit card expiration date). Related types: * google.type.
      # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
      class Date
        include Google::Apis::Core::Hashable
      
        # Day of a month. Must be from 1 to 31 and valid for the year and month, or 0 to
        # specify a year by itself or a year and month where the day isn't significant.
        # Corresponds to the JSON property `day`
        # @return [Fixnum]
        attr_accessor :day
      
        # Month of a year. Must be from 1 to 12, or 0 to specify a year without a month
        # and day.
        # Corresponds to the JSON property `month`
        # @return [Fixnum]
        attr_accessor :month
      
        # Year of the date. Must be from 1 to 9999, or 0 to specify a date without a
        # year.
        # Corresponds to the JSON property `year`
        # @return [Fixnum]
        attr_accessor :year
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @day = args[:day] if args.key?(:day)
          @month = args[:month] if args.key?(:month)
          @year = args[:year] if args.key?(:year)
        end
      end
      
      # Metadata about the EASA Flight Emissions Label.
      class EasaLabelMetadata
        include Google::Apis::Core::Hashable
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `labelExpiryDate`
        # @return [Google::Apis::TravelimpactmodelV1::Date]
        attr_accessor :label_expiry_date
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `labelIssueDate`
        # @return [Google::Apis::TravelimpactmodelV1::Date]
        attr_accessor :label_issue_date
      
        # Version of the label.
        # Corresponds to the JSON property `labelVersion`
        # @return [String]
        attr_accessor :label_version
      
        # Sustainable Aviation Fuel (SAF) emissions discount percentage applied to the
        # label. It is a percentage as a decimal. The values are in the interval [0,1].
        # For example, 0.0021 means 0.21%. This discount and reduction in emissions are
        # reported by the EASA label but they are not included in the CO2e estimates
        # distributed by this API.
        # Corresponds to the JSON property `safDiscountPercentage`
        # @return [Float]
        attr_accessor :saf_discount_percentage
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @label_expiry_date = args[:label_expiry_date] if args.key?(:label_expiry_date)
          @label_issue_date = args[:label_issue_date] if args.key?(:label_issue_date)
          @label_version = args[:label_version] if args.key?(:label_version)
          @saf_discount_percentage = args[:saf_discount_percentage] if args.key?(:saf_discount_percentage)
        end
      end
      
      # Details about the various emissions portions of the total
      # emissions_grams_per_pax value. The value of the summed breakdowns should
      # always equal emissions_grams_per_pax.
      class EmissionsBreakdown
        include Google::Apis::Core::Hashable
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `ttwEmissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :ttw_emissions_grams_per_pax
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `wttEmissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :wtt_emissions_grams_per_pax
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ttw_emissions_grams_per_pax = args[:ttw_emissions_grams_per_pax] if args.key?(:ttw_emissions_grams_per_pax)
          @wtt_emissions_grams_per_pax = args[:wtt_emissions_grams_per_pax] if args.key?(:wtt_emissions_grams_per_pax)
        end
      end
      
      # Represents the detailed breakdown of the well-to-tank and tank-to-wake
      # emissions into their individual components.
      class EmissionsBreakdownDetails
        include Google::Apis::Core::Hashable
      
        # Describes the components of the per-passenger tank-to-wake emission estimate
        # numbers. The sum of the values in this message equals the total tank-to-wake
        # emissions.
        # Corresponds to the JSON property `ttwEmissionsBreakdown`
        # @return [Google::Apis::TravelimpactmodelV1::TtwEmissionsBreakdown]
        attr_accessor :ttw_emissions_breakdown
      
        # Describes the components of the per-passenger well-to-tank emission estimate
        # numbers. The sum of the values in this message equals the total well-to-tank
        # emissions.
        # Corresponds to the JSON property `wttEmissionsBreakdown`
        # @return [Google::Apis::TravelimpactmodelV1::WttEmissionsBreakdown]
        attr_accessor :wtt_emissions_breakdown
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @ttw_emissions_breakdown = args[:ttw_emissions_breakdown] if args.key?(:ttw_emissions_breakdown)
          @wtt_emissions_breakdown = args[:wtt_emissions_breakdown] if args.key?(:wtt_emissions_breakdown)
        end
      end
      
      # Grouped emissions per seating class results.
      class EmissionsGramsPerPax
        include Google::Apis::Core::Hashable
      
        # Emissions for one passenger in business class in grams. This field is always
        # computed and populated, regardless of whether the aircraft has business class
        # seats or not.
        # Corresponds to the JSON property `business`
        # @return [Fixnum]
        attr_accessor :business
      
        # Emissions for one passenger in economy class in grams. This field is always
        # computed and populated, regardless of whether the aircraft has economy class
        # seats or not.
        # Corresponds to the JSON property `economy`
        # @return [Fixnum]
        attr_accessor :economy
      
        # Emissions for one passenger in first class in grams. This field is always
        # computed and populated, regardless of whether the aircraft has first class
        # seats or not.
        # Corresponds to the JSON property `first`
        # @return [Fixnum]
        attr_accessor :first
      
        # Emissions for one passenger in premium economy class in grams. This field is
        # always computed and populated, regardless of whether the aircraft has premium
        # economy class seats or not.
        # Corresponds to the JSON property `premiumEconomy`
        # @return [Fixnum]
        attr_accessor :premium_economy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @business = args[:business] if args.key?(:business)
          @economy = args[:economy] if args.key?(:economy)
          @first = args[:first] if args.key?(:first)
          @premium_economy = args[:premium_economy] if args.key?(:premium_economy)
        end
      end
      
      # All additional metadata.
      class EmissionsMetadata
        include Google::Apis::Core::Hashable
      
        # Metadata about the EASA Flight Emissions Label.
        # Corresponds to the JSON property `easaLabelMetadata`
        # @return [Google::Apis::TravelimpactmodelV1::EasaLabelMetadata]
        attr_accessor :easa_label_metadata
      
        # Information about the provenance of the data used to calculate emissions
        # estimates, including contributing factors and their data sources. In `
        # provenance_entries`, `provenance_entry_type` acts as the "key" identifying the
        # contributing factor, and there is always only one entry per entry type. The
        # remaining fields in each entry describe that specific entry type and may or
        # may not be populated depending on the contributing factor and available data.
        # Corresponds to the JSON property `emissionsProvenance`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsProvenance]
        attr_accessor :emissions_provenance
      
        # Contains metadata about the SAF mandate applied to a flight.
        # Corresponds to the JSON property `sustainableAviationFuelMetadata`
        # @return [Google::Apis::TravelimpactmodelV1::SustainableAviationFuelMetadata]
        attr_accessor :sustainable_aviation_fuel_metadata
      
        # Output only. Link to the `travelimpactmodel.org` Emissions Calculator website.
        # Example: https://travelimpactmodel.org/lookup/flight?itinerary=ZRH-BOS-LX-52-
        # 20261225.
        # Corresponds to the JSON property `timWebsiteEmissionsCalculatorUrl`
        # @return [String]
        attr_accessor :tim_website_emissions_calculator_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @easa_label_metadata = args[:easa_label_metadata] if args.key?(:easa_label_metadata)
          @emissions_provenance = args[:emissions_provenance] if args.key?(:emissions_provenance)
          @sustainable_aviation_fuel_metadata = args[:sustainable_aviation_fuel_metadata] if args.key?(:sustainable_aviation_fuel_metadata)
          @tim_website_emissions_calculator_url = args[:tim_website_emissions_calculator_url] if args.key?(:tim_website_emissions_calculator_url)
        end
      end
      
      # Information about the provenance of the data used to calculate emissions
      # estimates, including contributing factors and their data sources. In `
      # provenance_entries`, `provenance_entry_type` acts as the "key" identifying the
      # contributing factor, and there is always only one entry per entry type. The
      # remaining fields in each entry describe that specific entry type and may or
      # may not be populated depending on the contributing factor and available data.
      class EmissionsProvenance
        include Google::Apis::Core::Hashable
      
        # Output only. All contributing factors used to calculate emissions. Each entry
        # type (`provenance_entry_type`) acts as a "key" identifying the factor, with
        # always only one entry per entry type. The remaining fields describe that
        # specific factor and may or may not be populated.
        # Corresponds to the JSON property `provenanceEntries`
        # @return [Array<Google::Apis::TravelimpactmodelV1::EmissionsProvenanceEntry>]
        attr_accessor :provenance_entries
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @provenance_entries = args[:provenance_entries] if args.key?(:provenance_entries)
        end
      end
      
      # Details about a single contributing factor in emissions calculations. Each
      # entry represents a single factor where `provenance_entry_type` acts as the key
      # identifying the factor, and the other fields describe it and may or may not be
      # populated.
      class EmissionsProvenanceEntry
        include Google::Apis::Core::Hashable
      
        # Output only. The cargo mass fraction value. If not set, the cargo mass
        # fraction value is not available.
        # Corresponds to the JSON property `cargoMassFractionData`
        # @return [Float]
        attr_accessor :cargo_mass_fraction_data
      
        # Output only. Strategy for T100 cargo mass fraction.
        # Corresponds to the JSON property `cargoMassFractionT100Strategy`
        # @return [String]
        attr_accessor :cargo_mass_fraction_t100_strategy
      
        # Output only. Data category of the data source.
        # Corresponds to the JSON property `dataCategory`
        # @return [String]
        attr_accessor :data_category
      
        # Output only. Strategy for distance adjustment.
        # Corresponds to the JSON property `distanceAdjustmentStrategy`
        # @return [String]
        attr_accessor :distance_adjustment_strategy
      
        # Output only. The estimated distance flown in CCD flight phase in kilometers
        # value calculated using the distance adjustment factor (DAF). If not set, the
        # estimated flight distance value is not available.
        # Corresponds to the JSON property `estimatedFlightDistanceKm`
        # @return [Fixnum]
        attr_accessor :estimated_flight_distance_km
      
        # Output only. The fuel burn correction factor data. If not set, the fuel burn
        # correction factor value is not available.
        # Corresponds to the JSON property `fuelBurnCorrectionFactorData`
        # @return [Float]
        attr_accessor :fuel_burn_correction_factor_data
      
        # Output only. Strategy for fuel burn correction.
        # Corresponds to the JSON property `fuelBurnCorrectionStrategy`
        # @return [String]
        attr_accessor :fuel_burn_correction_strategy
      
        # Output only. Strategy for EEA fuel burn.
        # Corresponds to the JSON property `fuelBurnEeaStrategy`
        # @return [String]
        attr_accessor :fuel_burn_eea_strategy
      
        # Output only. Strategy for CH Aviation load factors.
        # Corresponds to the JSON property `loadFactorsChAviationStrategy`
        # @return [String]
        attr_accessor :load_factors_ch_aviation_strategy
      
        # Output only. The load factors data value. If not set, the load factors value
        # is not available.
        # Corresponds to the JSON property `loadFactorsData`
        # @return [Float]
        attr_accessor :load_factors_data
      
        # Output only. Strategy for T100 load factors.
        # Corresponds to the JSON property `loadFactorsT100Strategy`
        # @return [String]
        attr_accessor :load_factors_t100_strategy
      
        # Output only. The type of the provenance entry. Acts as the "key" identifying
        # the contributing factor; the remaining fields in this message describe it and
        # may or may not be populated.
        # Corresponds to the JSON property `provenanceEntryType`
        # @return [String]
        attr_accessor :provenance_entry_type
      
        # Output only. Strategy for IATA seat area ratios.
        # Corresponds to the JSON property `seatAreaRatioIataStrategy`
        # @return [String]
        attr_accessor :seat_area_ratio_iata_strategy
      
        # Output only. Strategy for short-lived climate pollutants.
        # Corresponds to the JSON property `shortLivedClimatePollutantStrategy`
        # @return [String]
        attr_accessor :short_lived_climate_pollutant_strategy
      
        # Output only. The source of the data.
        # Corresponds to the JSON property `source`
        # @return [String]
        attr_accessor :source
      
        # Output only. The version of the source data. For example, "2025/04".
        # Corresponds to the JSON property `sourceVersion`
        # @return [String]
        attr_accessor :source_version
      
        # Output only. Strategy for SAF mandates.
        # Corresponds to the JSON property `sustainableAviationFuelStrategy`
        # @return [String]
        attr_accessor :sustainable_aviation_fuel_strategy
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cargo_mass_fraction_data = args[:cargo_mass_fraction_data] if args.key?(:cargo_mass_fraction_data)
          @cargo_mass_fraction_t100_strategy = args[:cargo_mass_fraction_t100_strategy] if args.key?(:cargo_mass_fraction_t100_strategy)
          @data_category = args[:data_category] if args.key?(:data_category)
          @distance_adjustment_strategy = args[:distance_adjustment_strategy] if args.key?(:distance_adjustment_strategy)
          @estimated_flight_distance_km = args[:estimated_flight_distance_km] if args.key?(:estimated_flight_distance_km)
          @fuel_burn_correction_factor_data = args[:fuel_burn_correction_factor_data] if args.key?(:fuel_burn_correction_factor_data)
          @fuel_burn_correction_strategy = args[:fuel_burn_correction_strategy] if args.key?(:fuel_burn_correction_strategy)
          @fuel_burn_eea_strategy = args[:fuel_burn_eea_strategy] if args.key?(:fuel_burn_eea_strategy)
          @load_factors_ch_aviation_strategy = args[:load_factors_ch_aviation_strategy] if args.key?(:load_factors_ch_aviation_strategy)
          @load_factors_data = args[:load_factors_data] if args.key?(:load_factors_data)
          @load_factors_t100_strategy = args[:load_factors_t100_strategy] if args.key?(:load_factors_t100_strategy)
          @provenance_entry_type = args[:provenance_entry_type] if args.key?(:provenance_entry_type)
          @seat_area_ratio_iata_strategy = args[:seat_area_ratio_iata_strategy] if args.key?(:seat_area_ratio_iata_strategy)
          @short_lived_climate_pollutant_strategy = args[:short_lived_climate_pollutant_strategy] if args.key?(:short_lived_climate_pollutant_strategy)
          @source = args[:source] if args.key?(:source)
          @source_version = args[:source_version] if args.key?(:source_version)
          @sustainable_aviation_fuel_strategy = args[:sustainable_aviation_fuel_strategy] if args.key?(:sustainable_aviation_fuel_strategy)
        end
      end
      
      # All details related to a single request item for a direct flight emission
      # estimates.
      class Flight
        include Google::Apis::Core::Hashable
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `departureDate`
        # @return [Google::Apis::TravelimpactmodelV1::Date]
        attr_accessor :departure_date
      
        # Required. IATA airport code for flight destination, e.g. "JFK".
        # Corresponds to the JSON property `destination`
        # @return [String]
        attr_accessor :destination
      
        # Required. Flight number, e.g. 324.
        # Corresponds to the JSON property `flightNumber`
        # @return [Fixnum]
        attr_accessor :flight_number
      
        # Required. IATA carrier code, e.g. "AA".
        # Corresponds to the JSON property `operatingCarrierCode`
        # @return [String]
        attr_accessor :operating_carrier_code
      
        # Required. IATA airport code for flight origin, e.g. "LHR".
        # Corresponds to the JSON property `origin`
        # @return [String]
        attr_accessor :origin
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @departure_date = args[:departure_date] if args.key?(:departure_date)
          @destination = args[:destination] if args.key?(:destination)
          @flight_number = args[:flight_number] if args.key?(:flight_number)
          @operating_carrier_code = args[:operating_carrier_code] if args.key?(:operating_carrier_code)
          @origin = args[:origin] if args.key?(:origin)
        end
      end
      
      # Details about the specific flight's emissions.
      class FlightEmissionsDetails
        include Google::Apis::Core::Hashable
      
        # Output only. The significance of contrails warming impact compared to the
        # total CO2e emissions impact.
        # Corresponds to the JSON property `contrailsImpactBucket`
        # @return [String]
        attr_accessor :contrails_impact_bucket
      
        # Details about the various emissions portions of the total
        # emissions_grams_per_pax value. The value of the summed breakdowns should
        # always equal emissions_grams_per_pax.
        # Corresponds to the JSON property `emissionsBreakdown`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsBreakdown]
        attr_accessor :emissions_breakdown
      
        # Represents the detailed breakdown of the well-to-tank and tank-to-wake
        # emissions into their individual components.
        # Corresponds to the JSON property `emissionsBreakdownDetails`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsBreakdownDetails]
        attr_accessor :emissions_breakdown_details
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `emissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :emissions_grams_per_pax
      
        # Output only. The source of the emissions data.
        # Corresponds to the JSON property `source`
        # @return [String]
        attr_accessor :source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contrails_impact_bucket = args[:contrails_impact_bucket] if args.key?(:contrails_impact_bucket)
          @emissions_breakdown = args[:emissions_breakdown] if args.key?(:emissions_breakdown)
          @emissions_breakdown_details = args[:emissions_breakdown_details] if args.key?(:emissions_breakdown_details)
          @emissions_grams_per_pax = args[:emissions_grams_per_pax] if args.key?(:emissions_grams_per_pax)
          @source = args[:source] if args.key?(:source)
        end
      end
      
      # Direct flight with emission estimates details.
      class FlightWithDetailedEmissions
        include Google::Apis::Core::Hashable
      
        # All additional metadata.
        # Corresponds to the JSON property `emissionsMetadata`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsMetadata]
        attr_accessor :emissions_metadata
      
        # Output only. Errors detailing why detailed emission estimates could not be
        # returned for the flight. Empty when emission estimates are present.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Status>]
        attr_accessor :errors
      
        # All details related to a single request item for a direct flight emission
        # estimates.
        # Corresponds to the JSON property `flight`
        # @return [Google::Apis::TravelimpactmodelV1::Flight]
        attr_accessor :flight
      
        # Details about the specific flight's emissions.
        # Corresponds to the JSON property `flightEmissionsDetails`
        # @return [Google::Apis::TravelimpactmodelV1::FlightEmissionsDetails]
        attr_accessor :flight_emissions_details
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @emissions_metadata = args[:emissions_metadata] if args.key?(:emissions_metadata)
          @errors = args[:errors] if args.key?(:errors)
          @flight = args[:flight] if args.key?(:flight)
          @flight_emissions_details = args[:flight_emissions_details] if args.key?(:flight_emissions_details)
        end
      end
      
      # Direct flight with emission estimates.
      class FlightWithEmissions
        include Google::Apis::Core::Hashable
      
        # Optional. The significance of contrails warming impact compared to the total
        # CO2e emissions impact.
        # Corresponds to the JSON property `contrailsImpactBucket`
        # @return [String]
        attr_accessor :contrails_impact_bucket
      
        # Metadata about the EASA Flight Emissions Label.
        # Corresponds to the JSON property `easaLabelMetadata`
        # @return [Google::Apis::TravelimpactmodelV1::EasaLabelMetadata]
        attr_accessor :easa_label_metadata
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `emissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :emissions_grams_per_pax
      
        # Output only. Errors detailing why emission estimates could not be returned for
        # the flight. Empty when emission estimates are present.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Status>]
        attr_accessor :errors
      
        # All details related to a single request item for a direct flight emission
        # estimates.
        # Corresponds to the JSON property `flight`
        # @return [Google::Apis::TravelimpactmodelV1::Flight]
        attr_accessor :flight
      
        # Optional. The source of the emissions data.
        # Corresponds to the JSON property `source`
        # @return [String]
        attr_accessor :source
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @contrails_impact_bucket = args[:contrails_impact_bucket] if args.key?(:contrails_impact_bucket)
          @easa_label_metadata = args[:easa_label_metadata] if args.key?(:easa_label_metadata)
          @emissions_grams_per_pax = args[:emissions_grams_per_pax] if args.key?(:emissions_grams_per_pax)
          @errors = args[:errors] if args.key?(:errors)
          @flight = args[:flight] if args.key?(:flight)
          @source = args[:source] if args.key?(:source)
        end
      end
      
      # A pair of airports.
      class Market
        include Google::Apis::Core::Hashable
      
        # Required. IATA airport code for flight destination, e.g. "JFK".
        # Corresponds to the JSON property `destination`
        # @return [String]
        attr_accessor :destination
      
        # Required. IATA airport code for flight origin, e.g. "LHR".
        # Corresponds to the JSON property `origin`
        # @return [String]
        attr_accessor :origin
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @destination = args[:destination] if args.key?(:destination)
          @origin = args[:origin] if args.key?(:origin)
        end
      end
      
      # Travel Impact Model version. For more information about the model versioning
      # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
      class ModelVersion
        include Google::Apis::Core::Hashable
      
        # Dated versions: Model datasets are recreated with refreshed input data but no
        # change to the algorithms regularly.
        # Corresponds to the JSON property `dated`
        # @return [String]
        attr_accessor :dated
      
        # Major versions: Major changes to methodology (e.g. adding new data sources to
        # the model that lead to major output changes). Such changes will be infrequent
        # and announced well in advance. Might involve API version changes, which will
        # respect [Google Cloud API guidelines](https://cloud.google.com/endpoints/docs/
        # openapi/versioning-an-api#backwards-incompatible)
        # Corresponds to the JSON property `major`
        # @return [Fixnum]
        attr_accessor :major
      
        # Minor versions: Changes to the model that, while being consistent across
        # schema versions, change the model parameters or implementation.
        # Corresponds to the JSON property `minor`
        # @return [Fixnum]
        attr_accessor :minor
      
        # Patch versions: Implementation changes meant to address bugs or inaccuracies
        # in the model implementation.
        # Corresponds to the JSON property `patch`
        # @return [Fixnum]
        attr_accessor :patch
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @dated = args[:dated] if args.key?(:dated)
          @major = args[:major] if args.key?(:major)
          @minor = args[:minor] if args.key?(:minor)
          @patch = args[:patch] if args.key?(:patch)
        end
      end
      
      # Additional metadata about the Scope 3 flight emissions calculation.
      class Scope3EmissionsMetadata
        include Google::Apis::Core::Hashable
      
        # Information about the provenance of the data used to calculate emissions
        # estimates, including contributing factors and their data sources. In `
        # provenance_entries`, `provenance_entry_type` acts as the "key" identifying the
        # contributing factor, and there is always only one entry per entry type. The
        # remaining fields in each entry describe that specific entry type and may or
        # may not be populated depending on the contributing factor and available data.
        # Corresponds to the JSON property `emissionsProvenance`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsProvenance]
        attr_accessor :emissions_provenance
      
        # Output only. Link to the `travelimpactmodel.org` Emissions Calculator website.
        # Example: https://travelimpactmodel.org/lookup/scope3-flight?itinerary=ZRH-BOS-
        # LX-52-20241225-1.
        # Corresponds to the JSON property `timWebsiteEmissionsCalculatorUrl`
        # @return [String]
        attr_accessor :tim_website_emissions_calculator_url
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @emissions_provenance = args[:emissions_provenance] if args.key?(:emissions_provenance)
          @tim_website_emissions_calculator_url = args[:tim_website_emissions_calculator_url] if args.key?(:tim_website_emissions_calculator_url)
        end
      end
      
      # Scope 3 flight with emission estimates.
      class Scope3FlightEmissions
        include Google::Apis::Core::Hashable
      
        # Flight parameters with which the Scope 3 emissions are fetched.
        # Corresponds to the JSON property `flight`
        # @return [Google::Apis::TravelimpactmodelV1::Scope3FlightSegment]
        attr_accessor :flight
      
        # Travel Impact Model version. For more information about the model versioning
        # see [GitHub](https://github.com/google/travel-impact-model/#versioning).
        # Corresponds to the JSON property `modelVersion`
        # @return [Google::Apis::TravelimpactmodelV1::ModelVersion]
        attr_accessor :model_version
      
        # Optional. The source of the emissions data.
        # Corresponds to the JSON property `source`
        # @return [String]
        attr_accessor :source
      
        # Optional. Tank-to-wake flight emissions per passenger based on the requested
        # info.
        # Corresponds to the JSON property `ttwEmissionsGramsPerPax`
        # @return [Fixnum]
        attr_accessor :ttw_emissions_grams_per_pax
      
        # Optional. Well-to-tank flight emissions per passenger based on the requested
        # info.
        # Corresponds to the JSON property `wttEmissionsGramsPerPax`
        # @return [Fixnum]
        attr_accessor :wtt_emissions_grams_per_pax
      
        # Optional. Total flight emissions (sum of well-to-tank and tank-to-wake) per
        # passenger based on the requested info. This is the total emissions and unless
        # you have specific reasons for using TTW or WTT emissions, you should use this
        # number.
        # Corresponds to the JSON property `wtwEmissionsGramsPerPax`
        # @return [Fixnum]
        attr_accessor :wtw_emissions_grams_per_pax
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @flight = args[:flight] if args.key?(:flight)
          @model_version = args[:model_version] if args.key?(:model_version)
          @source = args[:source] if args.key?(:source)
          @ttw_emissions_grams_per_pax = args[:ttw_emissions_grams_per_pax] if args.key?(:ttw_emissions_grams_per_pax)
          @wtt_emissions_grams_per_pax = args[:wtt_emissions_grams_per_pax] if args.key?(:wtt_emissions_grams_per_pax)
          @wtw_emissions_grams_per_pax = args[:wtw_emissions_grams_per_pax] if args.key?(:wtw_emissions_grams_per_pax)
        end
      end
      
      # Flight parameters with which the Scope 3 emissions are fetched.
      class Scope3FlightSegment
        include Google::Apis::Core::Hashable
      
        # Required. The cabin class of the flight.
        # Corresponds to the JSON property `cabinClass`
        # @return [String]
        attr_accessor :cabin_class
      
        # Optional. 2-character [IATA carrier code](https://www.iata.org/en/publications/
        # directories/code-search/), e.g. `KE`. This is required if specific flight
        # matching is desired. Otherwise, this is unused for typical flight and distance-
        # based emissions models. This could be both operating and marketing carrier
        # code (i.e. codeshare is covered).
        # Corresponds to the JSON property `carrierCode`
        # @return [String]
        attr_accessor :carrier_code
      
        # Represents a whole or partial calendar date, such as a birthday. The time of
        # day and time zone are either specified elsewhere or are insignificant. The
        # date is relative to the Gregorian Calendar. This can represent one of the
        # following: * A full date, with non-zero year, month, and day values. * A month
        # and day, with a zero year (for example, an anniversary). * A year on its own,
        # with a zero month and a zero day. * A year and month, with a zero day (for
        # example, a credit card expiration date). Related types: * google.type.
        # TimeOfDay * google.type.DateTime * google.protobuf.Timestamp
        # Corresponds to the JSON property `departureDate`
        # @return [Google::Apis::TravelimpactmodelV1::Date]
        attr_accessor :departure_date
      
        # Optional. 3-character [IATA airport code](https://www.iata.org/en/publications/
        # directories/code-search/) for flight destination, e.g. `ICN`. This is used to
        # match specific flight if provided alongside origin, carrier, and flight number.
        # If there is no match, we will first try to match the flight to a typical
        # flight between the provided origin and destination airports. Otherwise, we
        # will use the distance-based emissions model if the flight distance is provided.
        # Corresponds to the JSON property `destination`
        # @return [String]
        attr_accessor :destination
      
        # Optional. Distance in kilometers, e.g. `2423`, from `1`, `1e12`) km. This is
        # used to match a flight to distance-based emissions when origin and destination
        # are not provided or there are no matching TIM-based or typical flight
        # emissions. Note that distance is not computed from [origin and destination, so
        # this field must be explicitly provided if you want to request or fall back to
        # distance-based emissions.
        # Corresponds to the JSON property `distanceKm`
        # @return [Fixnum]
        attr_accessor :distance_km
      
        # Optional. Up to 4-digit [flight number](https://en.wikipedia.org/wiki/
        # Flight_number), e.g. `71`, from [1, 9999]. This is first used to match a
        # specific flight if a flight number is specified alongside origin, destination,
        # and carrier. If a flight number is not specified, we will first try to match
        # the flight to a typical flight between the provided origin and destination
        # airports. If that fails and/or origin & destination are not provided, we will
        # use the distance-based emissions model based on the flight distance provided.
        # Corresponds to the JSON property `flightNumber`
        # @return [Fixnum]
        attr_accessor :flight_number
      
        # Optional. 3-character [IATA airport code](https://www.iata.org/en/publications/
        # directories/code-search/) for flight origin, e.g. `YVR`. This is used to match
        # specific flight if provided alongside destination, carrier, and flight number.
        # If there is no match, we will first try to match the flight to a typical
        # flight between the provided origin and destination airports. Otherwise, we
        # will use the distance-based emissions model if the flight distance is provided.
        # Corresponds to the JSON property `origin`
        # @return [String]
        attr_accessor :origin
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @cabin_class = args[:cabin_class] if args.key?(:cabin_class)
          @carrier_code = args[:carrier_code] if args.key?(:carrier_code)
          @departure_date = args[:departure_date] if args.key?(:departure_date)
          @destination = args[:destination] if args.key?(:destination)
          @distance_km = args[:distance_km] if args.key?(:distance_km)
          @flight_number = args[:flight_number] if args.key?(:flight_number)
          @origin = args[:origin] if args.key?(:origin)
        end
      end
      
      # Scope 3 flight segment with detailed emission estimates.
      class Scope3FlightWithDetailedEmissions
        include Google::Apis::Core::Hashable
      
        # Additional metadata about the Scope 3 flight emissions calculation.
        # Corresponds to the JSON property `emissionsMetadata`
        # @return [Google::Apis::TravelimpactmodelV1::Scope3EmissionsMetadata]
        attr_accessor :emissions_metadata
      
        # Scope 3 flight with emission estimates.
        # Corresponds to the JSON property `flightEmissions`
        # @return [Google::Apis::TravelimpactmodelV1::Scope3FlightEmissions]
        attr_accessor :flight_emissions
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @emissions_metadata = args[:emissions_metadata] if args.key?(:emissions_metadata)
          @flight_emissions = args[:flight_emissions] if args.key?(:flight_emissions)
        end
      end
      
      # Details about the various emissions from short-lived climate pollutants (SLCPs)
      # .
      class SlcpEmissionsBreakdown
        include Google::Apis::Core::Hashable
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `h2oEmissionsCo2eGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :h2o_emissions_co2e_grams_per_pax
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `noxEmissionsCo2eGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :nox_emissions_co2e_grams_per_pax
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `nvpmEmissionsCo2eGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :nvpm_emissions_co2e_grams_per_pax
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `soxEmissionsCo2eGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :sox_emissions_co2e_grams_per_pax
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @h2o_emissions_co2e_grams_per_pax = args[:h2o_emissions_co2e_grams_per_pax] if args.key?(:h2o_emissions_co2e_grams_per_pax)
          @nox_emissions_co2e_grams_per_pax = args[:nox_emissions_co2e_grams_per_pax] if args.key?(:nox_emissions_co2e_grams_per_pax)
          @nvpm_emissions_co2e_grams_per_pax = args[:nvpm_emissions_co2e_grams_per_pax] if args.key?(:nvpm_emissions_co2e_grams_per_pax)
          @sox_emissions_co2e_grams_per_pax = args[:sox_emissions_co2e_grams_per_pax] if args.key?(:sox_emissions_co2e_grams_per_pax)
        end
      end
      
      # Represents an error encountered while processing an individual flight or
      # market in a request. When emission estimates cannot be computed for a
      # requested item, the `errors` field contains one or more `Status` objects
      # describing why: * `INVALID_ARGUMENT` (`code` `3`): Reports input errors on the
      # requested item, such as missing or invalid airport codes, operating carrier
      # codes, flight numbers, or departure dates. Multiple `Status` entries may be
      # returned if multiple input fields are invalid. * `NOT_FOUND` (`code` `5`):
      # Indicates that no emission estimates matched the requested flight or market
      # inputs.
      class Status
        include Google::Apis::Core::Hashable
      
        # The numeric status code corresponding to a `google.rpc.Code` enum value: * `3`
        # (`INVALID_ARGUMENT`): Input error (for example, a missing or invalid airport
        # or carrier code). * `5` (`NOT_FOUND`): No emission estimates matched the
        # requested inputs.
        # Corresponds to the JSON property `code`
        # @return [Fixnum]
        attr_accessor :code
      
        # Additional structured error details, when available.
        # Corresponds to the JSON property `details`
        # @return [Array<Hash<String,Object>>]
        attr_accessor :details
      
        # A human-readable error message in English describing why emission estimates
        # could not be returned for the requested item.
        # Corresponds to the JSON property `message`
        # @return [String]
        attr_accessor :message
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @code = args[:code] if args.key?(:code)
          @details = args[:details] if args.key?(:details)
          @message = args[:message] if args.key?(:message)
        end
      end
      
      # Contains metadata about the SAF mandate applied to a flight.
      class SustainableAviationFuelMetadata
        include Google::Apis::Core::Hashable
      
        # Output only. The fraction of the fuel that is SAF, calculated from the
        # previous year's data. The values are in the interval [0, 1]. For example, 0.
        # 006 means 0.6%.
        # Corresponds to the JSON property `blendRatio`
        # @return [Float]
        attr_accessor :blend_ratio
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @blend_ratio = args[:blend_ratio] if args.key?(:blend_ratio)
        end
      end
      
      # Describes the components of the per-passenger tank-to-wake emission estimate
      # numbers. The sum of the values in this message equals the total tank-to-wake
      # emissions.
      class TtwEmissionsBreakdown
        include Google::Apis::Core::Hashable
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `baselineEmissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :baseline_emissions_grams_per_pax
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `safAdjustmentEmissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :saf_adjustment_emissions_grams_per_pax
      
        # Details about the various emissions from short-lived climate pollutants (SLCPs)
        # .
        # Corresponds to the JSON property `slcpEmissionsBreakdown`
        # @return [Google::Apis::TravelimpactmodelV1::SlcpEmissionsBreakdown]
        attr_accessor :slcp_emissions_breakdown
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @baseline_emissions_grams_per_pax = args[:baseline_emissions_grams_per_pax] if args.key?(:baseline_emissions_grams_per_pax)
          @saf_adjustment_emissions_grams_per_pax = args[:saf_adjustment_emissions_grams_per_pax] if args.key?(:saf_adjustment_emissions_grams_per_pax)
          @slcp_emissions_breakdown = args[:slcp_emissions_breakdown] if args.key?(:slcp_emissions_breakdown)
        end
      end
      
      # Typical flight emission estimates for a certain market
      class TypicalFlightEmissions
        include Google::Apis::Core::Hashable
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `emissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :emissions_grams_per_pax
      
        # Output only. Errors detailing why typical flight emission estimates could not
        # be returned for the market. Empty when emission estimates are present.
        # Corresponds to the JSON property `errors`
        # @return [Array<Google::Apis::TravelimpactmodelV1::Status>]
        attr_accessor :errors
      
        # A pair of airports.
        # Corresponds to the JSON property `market`
        # @return [Google::Apis::TravelimpactmodelV1::Market]
        attr_accessor :market
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @emissions_grams_per_pax = args[:emissions_grams_per_pax] if args.key?(:emissions_grams_per_pax)
          @errors = args[:errors] if args.key?(:errors)
          @market = args[:market] if args.key?(:market)
        end
      end
      
      # Describes the components of the per-passenger well-to-tank emission estimate
      # numbers. The sum of the values in this message equals the total well-to-tank
      # emissions.
      class WttEmissionsBreakdown
        include Google::Apis::Core::Hashable
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `baselineEmissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :baseline_emissions_grams_per_pax
      
        # Grouped emissions per seating class results.
        # Corresponds to the JSON property `safAdjustmentEmissionsGramsPerPax`
        # @return [Google::Apis::TravelimpactmodelV1::EmissionsGramsPerPax]
        attr_accessor :saf_adjustment_emissions_grams_per_pax
      
        def initialize(**args)
           update!(**args)
        end
      
        # Update properties of this object
        def update!(**args)
          @baseline_emissions_grams_per_pax = args[:baseline_emissions_grams_per_pax] if args.key?(:baseline_emissions_grams_per_pax)
          @saf_adjustment_emissions_grams_per_pax = args[:saf_adjustment_emissions_grams_per_pax] if args.key?(:saf_adjustment_emissions_grams_per_pax)
        end
      end
    end
  end
end
