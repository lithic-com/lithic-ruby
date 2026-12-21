# frozen_string_literal: true

module Lithic
  module Models
    module Reports
      module Settlement
        # @see Lithic::Resources::Reports::Settlement::NetworkTotals#list
        class NetworkTotalListParams < Lithic::Internal::Type::BaseModel
          extend Lithic::Internal::Type::RequestParameters::Converter
          include Lithic::Internal::Type::RequestParameters

          # @!attribute begin_
          #   Datetime in RFC 3339 format. Only entries created on or after the specified time
          #   will be included. UTC time zone.
          #
          #   @return [Time, nil]
          optional :begin_, Time

          # @!attribute end_
          #   Datetime in RFC 3339 format. Only entries created before the specified time will
          #   be included. UTC time zone.
          #
          #   @return [Time, nil]
          optional :end_, Time

          # @!attribute ending_before
          #   A cursor representing an item's token before which a page of results should end.
          #   Used to retrieve the previous page of results before this item.
          #
          #   @return [String, nil]
          optional :ending_before, String

          # @!attribute institution_id
          #   Institution ID to filter on.
          #
          #   @return [String, nil]
          optional :institution_id, String

          # @!attribute lithic_report_date
          #   Singular Lithic report date to filter on (YYYY-MM-DD). Cannot be populated in
          #   conjunction with lithic_report_date_begin or lithic_report_date_end
          #
          #   @return [Date, nil]
          optional :lithic_report_date, Date

          # @!attribute lithic_report_date_begin
          #   Earliest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          #
          #   @return [Date, nil]
          optional :lithic_report_date_begin, Date

          # @!attribute lithic_report_date_end
          #   Latest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          #
          #   @return [Date, nil]
          optional :lithic_report_date_end, Date

          # @!attribute network
          #   Network to filter on.
          #
          #   @return [Symbol, Lithic::Models::Reports::Settlement::NetworkTotalListParams::Network, nil]
          optional :network, enum: -> { Lithic::Reports::Settlement::NetworkTotalListParams::Network }

          # @!attribute network_report_date
          #   Singular network report date to filter on (YYYY-MM-DD). Cannot be populated in
          #   conjunction with network_report_date_begin, network_report_date_end or the
          #   report_date parameters
          #
          #   @return [Date, nil]
          optional :network_report_date, Date

          # @!attribute network_report_date_begin
          #   Earliest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be
          #   populated in conjunction with the report_date parameters
          #
          #   @return [Date, nil]
          optional :network_report_date_begin, Date

          # @!attribute network_report_date_end
          #   Latest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be
          #   populated in conjunction with the report_date parameters
          #
          #   @return [Date, nil]
          optional :network_report_date_end, Date

          # @!attribute page_size
          #   Number of records per page.
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!attribute report_date
          #   Deprecated: Use network_report_date. Singular report date to filter on
          #   (YYYY-MM-DD). Cannot be populated in conjunction with report_date_begin or
          #   report_date_end
          #
          #   @return [Date, nil]
          optional :report_date, Date

          # @!attribute report_date_begin
          #   Deprecated: Use network_report_date_begin. Earliest report date to filter on,
          #   inclusive (YYYY-MM-DD)
          #
          #   @return [Date, nil]
          optional :report_date_begin, Date

          # @!attribute report_date_end
          #   Deprecated: Use network_report_date_end. Latest report date to filter on,
          #   inclusive (YYYY-MM-DD)
          #
          #   @return [Date, nil]
          optional :report_date_end, Date

          # @!attribute settlement_institution_id
          #   Settlement institution ID to filter on.
          #
          #   @return [String, nil]
          optional :settlement_institution_id, String

          # @!attribute starting_after
          #   A cursor representing an item's token after which a page of results should
          #   begin. Used to retrieve the next page of results after this item.
          #
          #   @return [String, nil]
          optional :starting_after, String

          # @!method initialize(begin_: nil, end_: nil, ending_before: nil, institution_id: nil, lithic_report_date: nil, lithic_report_date_begin: nil, lithic_report_date_end: nil, network: nil, network_report_date: nil, network_report_date_begin: nil, network_report_date_end: nil, page_size: nil, report_date: nil, report_date_begin: nil, report_date_end: nil, settlement_institution_id: nil, starting_after: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Lithic::Models::Reports::Settlement::NetworkTotalListParams} for more details.
          #
          #   @param begin_ [Time] Datetime in RFC 3339 format. Only entries created on or after the specified time
          #
          #   @param end_ [Time] Datetime in RFC 3339 format. Only entries created before the specified time will
          #
          #   @param ending_before [String] A cursor representing an item's token before which a page of results should end.
          #
          #   @param institution_id [String] Institution ID to filter on.
          #
          #   @param lithic_report_date [Date] Singular Lithic report date to filter on (YYYY-MM-DD). Cannot be populated in co
          #
          #   @param lithic_report_date_begin [Date] Earliest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          #
          #   @param lithic_report_date_end [Date] Latest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          #
          #   @param network [Symbol, Lithic::Models::Reports::Settlement::NetworkTotalListParams::Network] Network to filter on.
          #
          #   @param network_report_date [Date] Singular network report date to filter on (YYYY-MM-DD). Cannot be populated in c
          #
          #   @param network_report_date_begin [Date] Earliest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be pop
          #
          #   @param network_report_date_end [Date] Latest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be popul
          #
          #   @param page_size [Integer] Number of records per page.
          #
          #   @param report_date [Date] Deprecated: Use network_report_date. Singular report date to filter on (YYYY-MM-
          #
          #   @param report_date_begin [Date] Deprecated: Use network_report_date_begin. Earliest report date to filter on, in
          #
          #   @param report_date_end [Date] Deprecated: Use network_report_date_end. Latest report date to filter on, inclus
          #
          #   @param settlement_institution_id [String] Settlement institution ID to filter on.
          #
          #   @param starting_after [String] A cursor representing an item's token after which a page of results should begin
          #
          #   @param request_options [Lithic::RequestOptions, Hash{Symbol=>Object}]

          # Network to filter on.
          module Network
            extend Lithic::Internal::Type::Enum

            ALLPOINT = :ALLPOINT
            AMEX = :AMEX
            VISA = :VISA
            MASTERCARD = :MASTERCARD
            MAESTRO = :MAESTRO
            INTERLINK = :INTERLINK
            MONEYPASS = :MONEYPASS
            NYCE = :NYCE

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end
      end
    end
  end
end
