# frozen_string_literal: true

module Lithic
  module Resources
    class Reports
      class Settlement
        class NetworkTotals
          # Retrieve a specific network total record by token. Not available in sandbox.
          #
          # @overload retrieve(token, request_options: {})
          #
          # @param token [String] Token of the network total record to retrieve
          #
          # @param request_options [Lithic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Lithic::Models::NetworkTotal]
          #
          # @see Lithic::Models::Reports::Settlement::NetworkTotalRetrieveParams
          def retrieve(token, params = {})
            @client.request(
              method: :get,
              path: ["v1/reports/settlement/network_totals/%1$s", token],
              model: Lithic::NetworkTotal,
              options: params[:request_options]
            )
          end

          # Some parameter documentations has been truncated, see
          # {Lithic::Models::Reports::Settlement::NetworkTotalListParams} for more details.
          #
          # List network total records with optional filters. Not available in sandbox.
          #
          # @overload list(begin_: nil, end_: nil, ending_before: nil, institution_id: nil, lithic_report_date: nil, lithic_report_date_begin: nil, lithic_report_date_end: nil, network: nil, network_report_date: nil, network_report_date_begin: nil, network_report_date_end: nil, page_size: nil, report_date: nil, report_date_begin: nil, report_date_end: nil, settlement_institution_id: nil, starting_after: nil, request_options: {})
          #
          # @param begin_ [Time] Datetime in RFC 3339 format. Only entries created on or after the specified time
          #
          # @param end_ [Time] Datetime in RFC 3339 format. Only entries created before the specified time will
          #
          # @param ending_before [String] A cursor representing an item's token before which a page of results should end.
          #
          # @param institution_id [String] Institution ID to filter on.
          #
          # @param lithic_report_date [Date] Singular Lithic report date to filter on (YYYY-MM-DD). Cannot be populated in co
          #
          # @param lithic_report_date_begin [Date] Earliest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          #
          # @param lithic_report_date_end [Date] Latest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          #
          # @param network [Symbol, Lithic::Models::Reports::Settlement::NetworkTotalListParams::Network] Network to filter on.
          #
          # @param network_report_date [Date] Singular network report date to filter on (YYYY-MM-DD). Cannot be populated in c
          #
          # @param network_report_date_begin [Date] Earliest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be pop
          #
          # @param network_report_date_end [Date] Latest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be popul
          #
          # @param page_size [Integer] Number of records per page.
          #
          # @param report_date [Date] Deprecated: Use network_report_date. Singular report date to filter on (YYYY-MM-
          #
          # @param report_date_begin [Date] Deprecated: Use network_report_date_begin. Earliest report date to filter on, in
          #
          # @param report_date_end [Date] Deprecated: Use network_report_date_end. Latest report date to filter on, inclus
          #
          # @param settlement_institution_id [String] Settlement institution ID to filter on.
          #
          # @param starting_after [String] A cursor representing an item's token after which a page of results should begin
          #
          # @param request_options [Lithic::RequestOptions, Hash{Symbol=>Object}, nil]
          #
          # @return [Lithic::Internal::CursorPage<Lithic::Models::NetworkTotal>]
          #
          # @see Lithic::Models::Reports::Settlement::NetworkTotalListParams
          def list(params = {})
            parsed, options = Lithic::Reports::Settlement::NetworkTotalListParams.dump_request(params)
            query = Lithic::Internal::Util.encode_query_params(parsed)
            @client.request(
              method: :get,
              path: "v1/reports/settlement/network_totals",
              query: query.transform_keys(begin_: "begin", end_: "end"),
              page: Lithic::Internal::CursorPage,
              model: Lithic::NetworkTotal,
              options: options
            )
          end

          # @api private
          #
          # @param client [Lithic::Client]
          def initialize(client:)
            @client = client
          end
        end
      end
    end
  end
end
