# typed: strong

module Lithic
  module Models
    module Reports
      module Settlement
        class NetworkTotalListParams < Lithic::Internal::Type::BaseModel
          extend Lithic::Internal::Type::RequestParameters::Converter
          include Lithic::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Lithic::Reports::Settlement::NetworkTotalListParams,
                Lithic::Internal::AnyHash
              )
            end

          # Datetime in RFC 3339 format. Only entries created on or after the specified time
          # will be included. UTC time zone.
          sig { returns(T.nilable(Time)) }
          attr_reader :begin_

          sig { params(begin_: Time).void }
          attr_writer :begin_

          # Datetime in RFC 3339 format. Only entries created before the specified time will
          # be included. UTC time zone.
          sig { returns(T.nilable(Time)) }
          attr_reader :end_

          sig { params(end_: Time).void }
          attr_writer :end_

          # A cursor representing an item's token before which a page of results should end.
          # Used to retrieve the previous page of results before this item.
          sig { returns(T.nilable(String)) }
          attr_reader :ending_before

          sig { params(ending_before: String).void }
          attr_writer :ending_before

          # Institution ID to filter on.
          sig { returns(T.nilable(String)) }
          attr_reader :institution_id

          sig { params(institution_id: String).void }
          attr_writer :institution_id

          # Singular Lithic report date to filter on (YYYY-MM-DD). Cannot be populated in
          # conjunction with lithic_report_date_begin or lithic_report_date_end
          sig { returns(T.nilable(Date)) }
          attr_reader :lithic_report_date

          sig { params(lithic_report_date: Date).void }
          attr_writer :lithic_report_date

          # Earliest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          sig { returns(T.nilable(Date)) }
          attr_reader :lithic_report_date_begin

          sig { params(lithic_report_date_begin: Date).void }
          attr_writer :lithic_report_date_begin

          # Latest Lithic report date to filter on, inclusive (YYYY-MM-DD)
          sig { returns(T.nilable(Date)) }
          attr_reader :lithic_report_date_end

          sig { params(lithic_report_date_end: Date).void }
          attr_writer :lithic_report_date_end

          # Network to filter on.
          sig do
            returns(
              T.nilable(
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::OrSymbol
              )
            )
          end
          attr_reader :network

          sig do
            params(
              network:
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::OrSymbol
            ).void
          end
          attr_writer :network

          # Singular network report date to filter on (YYYY-MM-DD). Cannot be populated in
          # conjunction with network_report_date_begin, network_report_date_end or the
          # report_date parameters
          sig { returns(T.nilable(Date)) }
          attr_reader :network_report_date

          sig { params(network_report_date: Date).void }
          attr_writer :network_report_date

          # Earliest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be
          # populated in conjunction with the report_date parameters
          sig { returns(T.nilable(Date)) }
          attr_reader :network_report_date_begin

          sig { params(network_report_date_begin: Date).void }
          attr_writer :network_report_date_begin

          # Latest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be
          # populated in conjunction with the report_date parameters
          sig { returns(T.nilable(Date)) }
          attr_reader :network_report_date_end

          sig { params(network_report_date_end: Date).void }
          attr_writer :network_report_date_end

          # Number of records per page.
          sig { returns(T.nilable(Integer)) }
          attr_reader :page_size

          sig { params(page_size: Integer).void }
          attr_writer :page_size

          # Deprecated: Use network_report_date. Singular report date to filter on
          # (YYYY-MM-DD). Cannot be populated in conjunction with report_date_begin or
          # report_date_end
          sig { returns(T.nilable(Date)) }
          attr_reader :report_date

          sig { params(report_date: Date).void }
          attr_writer :report_date

          # Deprecated: Use network_report_date_begin. Earliest report date to filter on,
          # inclusive (YYYY-MM-DD)
          sig { returns(T.nilable(Date)) }
          attr_reader :report_date_begin

          sig { params(report_date_begin: Date).void }
          attr_writer :report_date_begin

          # Deprecated: Use network_report_date_end. Latest report date to filter on,
          # inclusive (YYYY-MM-DD)
          sig { returns(T.nilable(Date)) }
          attr_reader :report_date_end

          sig { params(report_date_end: Date).void }
          attr_writer :report_date_end

          # Settlement institution ID to filter on.
          sig { returns(T.nilable(String)) }
          attr_reader :settlement_institution_id

          sig { params(settlement_institution_id: String).void }
          attr_writer :settlement_institution_id

          # A cursor representing an item's token after which a page of results should
          # begin. Used to retrieve the next page of results after this item.
          sig { returns(T.nilable(String)) }
          attr_reader :starting_after

          sig { params(starting_after: String).void }
          attr_writer :starting_after

          sig do
            params(
              begin_: Time,
              end_: Time,
              ending_before: String,
              institution_id: String,
              lithic_report_date: Date,
              lithic_report_date_begin: Date,
              lithic_report_date_end: Date,
              network:
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::OrSymbol,
              network_report_date: Date,
              network_report_date_begin: Date,
              network_report_date_end: Date,
              page_size: Integer,
              report_date: Date,
              report_date_begin: Date,
              report_date_end: Date,
              settlement_institution_id: String,
              starting_after: String,
              request_options: Lithic::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # Datetime in RFC 3339 format. Only entries created on or after the specified time
            # will be included. UTC time zone.
            begin_: nil,
            # Datetime in RFC 3339 format. Only entries created before the specified time will
            # be included. UTC time zone.
            end_: nil,
            # A cursor representing an item's token before which a page of results should end.
            # Used to retrieve the previous page of results before this item.
            ending_before: nil,
            # Institution ID to filter on.
            institution_id: nil,
            # Singular Lithic report date to filter on (YYYY-MM-DD). Cannot be populated in
            # conjunction with lithic_report_date_begin or lithic_report_date_end
            lithic_report_date: nil,
            # Earliest Lithic report date to filter on, inclusive (YYYY-MM-DD)
            lithic_report_date_begin: nil,
            # Latest Lithic report date to filter on, inclusive (YYYY-MM-DD)
            lithic_report_date_end: nil,
            # Network to filter on.
            network: nil,
            # Singular network report date to filter on (YYYY-MM-DD). Cannot be populated in
            # conjunction with network_report_date_begin, network_report_date_end or the
            # report_date parameters
            network_report_date: nil,
            # Earliest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be
            # populated in conjunction with the report_date parameters
            network_report_date_begin: nil,
            # Latest network report date to filter on, inclusive (YYYY-MM-DD). Cannot be
            # populated in conjunction with the report_date parameters
            network_report_date_end: nil,
            # Number of records per page.
            page_size: nil,
            # Deprecated: Use network_report_date. Singular report date to filter on
            # (YYYY-MM-DD). Cannot be populated in conjunction with report_date_begin or
            # report_date_end
            report_date: nil,
            # Deprecated: Use network_report_date_begin. Earliest report date to filter on,
            # inclusive (YYYY-MM-DD)
            report_date_begin: nil,
            # Deprecated: Use network_report_date_end. Latest report date to filter on,
            # inclusive (YYYY-MM-DD)
            report_date_end: nil,
            # Settlement institution ID to filter on.
            settlement_institution_id: nil,
            # A cursor representing an item's token after which a page of results should
            # begin. Used to retrieve the next page of results after this item.
            starting_after: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                begin_: Time,
                end_: Time,
                ending_before: String,
                institution_id: String,
                lithic_report_date: Date,
                lithic_report_date_begin: Date,
                lithic_report_date_end: Date,
                network:
                  Lithic::Reports::Settlement::NetworkTotalListParams::Network::OrSymbol,
                network_report_date: Date,
                network_report_date_begin: Date,
                network_report_date_end: Date,
                page_size: Integer,
                report_date: Date,
                report_date_begin: Date,
                report_date_end: Date,
                settlement_institution_id: String,
                starting_after: String,
                request_options: Lithic::RequestOptions
              }
            )
          end
          def to_hash
          end

          # Network to filter on.
          module Network
            extend Lithic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Lithic::Reports::Settlement::NetworkTotalListParams::Network
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ALLPOINT =
              T.let(
                :ALLPOINT,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )
            AMEX =
              T.let(
                :AMEX,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )
            VISA =
              T.let(
                :VISA,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )
            MASTERCARD =
              T.let(
                :MASTERCARD,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )
            MAESTRO =
              T.let(
                :MAESTRO,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )
            INTERLINK =
              T.let(
                :INTERLINK,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )
            MONEYPASS =
              T.let(
                :MONEYPASS,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )
            NYCE =
              T.let(
                :NYCE,
                Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Lithic::Reports::Settlement::NetworkTotalListParams::Network::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end
    end
  end
end
