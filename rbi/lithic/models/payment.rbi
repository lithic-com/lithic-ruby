# typed: strong

module Lithic
  module Models
    class Payment < Lithic::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Lithic::Payment, Lithic::Internal::AnyHash) }

      # Unique identifier for the transaction
      sig { returns(String) }
      attr_accessor :token

      # Transaction category
      sig { returns(Lithic::Payment::Category::TaggedSymbol) }
      attr_accessor :category

      # ISO 8601 timestamp of when the transaction was created
      sig { returns(Time) }
      attr_accessor :created

      # Transaction descriptor
      sig { returns(String) }
      attr_accessor :descriptor

      # Transfer direction
      sig { returns(Lithic::Payment::Direction::TaggedSymbol) }
      attr_accessor :direction

      # List of transaction events
      sig { returns(T::Array[Lithic::Payment::Event]) }
      attr_accessor :events

      # PAYMENT - Payment Transaction
      sig { returns(Symbol) }
      attr_accessor :family

      # Financial account token
      sig { returns(String) }
      attr_accessor :financial_account_token

      # Transfer method
      sig { returns(Lithic::Payment::Method::TaggedSymbol) }
      attr_accessor :method_

      # Method-specific attributes
      sig { returns(Lithic::Payment::MethodAttributes::Variants) }
      attr_accessor :method_attributes

      # Pending amount in cents
      sig { returns(Integer) }
      attr_accessor :pending_amount

      # Account tokens related to a payment transaction
      sig { returns(T.nilable(Lithic::Payment::RelatedAccountTokens)) }
      attr_reader :related_account_tokens

      sig do
        params(
          related_account_tokens:
            T.nilable(Lithic::Payment::RelatedAccountTokens::OrHash)
        ).void
      end
      attr_writer :related_account_tokens

      # Transaction result
      sig { returns(Lithic::Payment::Result::TaggedSymbol) }
      attr_accessor :result

      # Settled amount in cents
      sig { returns(Integer) }
      attr_accessor :settled_amount

      # Transaction source
      sig { returns(Lithic::Payment::Source::TaggedSymbol) }
      attr_accessor :source

      # The status of the transaction
      sig { returns(Lithic::Payment::Status::TaggedSymbol) }
      attr_accessor :status

      # ISO 8601 timestamp of when the transaction was last updated
      sig { returns(Time) }
      attr_accessor :updated

      # Token of the blockchain recipient the payout is sent to
      sig { returns(T.nilable(String)) }
      attr_accessor :blockchain_recipient_token

      # Currency of the transaction in ISO 4217 format
      sig { returns(T.nilable(String)) }
      attr_reader :currency

      sig { params(currency: String).void }
      attr_writer :currency

      # Expected release date for the transaction
      sig { returns(T.nilable(Date)) }
      attr_accessor :expected_release_date

      # External bank account token
      sig { returns(T.nilable(String)) }
      attr_accessor :external_bank_account_token

      # Key-value pairs for tagging resources. Tags allow you to associate arbitrary
      # metadata with a resource for your own purposes. A resource can have at most 50
      # tags, with keys up to 40 characters and values up to 500 characters
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :tags

      sig { params(tags: T::Hash[Symbol, String]).void }
      attr_writer :tags

      sig { returns(T.nilable(Lithic::Payment::Type::TaggedSymbol)) }
      attr_reader :type

      sig { params(type: Lithic::Payment::Type::OrSymbol).void }
      attr_writer :type

      # User-defined identifier
      sig { returns(T.nilable(String)) }
      attr_accessor :user_defined_id

      # Payment transaction
      sig do
        params(
          token: String,
          category: Lithic::Payment::Category::OrSymbol,
          created: Time,
          descriptor: String,
          direction: Lithic::Payment::Direction::OrSymbol,
          events: T::Array[Lithic::Payment::Event::OrHash],
          financial_account_token: String,
          method_: Lithic::Payment::Method::OrSymbol,
          method_attributes:
            T.any(
              Lithic::Payment::MethodAttributes::ACHMethodAttributes::OrHash,
              Lithic::Payment::MethodAttributes::WireMethodAttributes::OrHash,
              Lithic::Payment::MethodAttributes::StablecoinMethodAttributes::OrHash
            ),
          pending_amount: Integer,
          related_account_tokens:
            T.nilable(Lithic::Payment::RelatedAccountTokens::OrHash),
          result: Lithic::Payment::Result::OrSymbol,
          settled_amount: Integer,
          source: Lithic::Payment::Source::OrSymbol,
          status: Lithic::Payment::Status::OrSymbol,
          updated: Time,
          blockchain_recipient_token: T.nilable(String),
          currency: String,
          expected_release_date: T.nilable(Date),
          external_bank_account_token: T.nilable(String),
          tags: T::Hash[Symbol, String],
          type: Lithic::Payment::Type::OrSymbol,
          user_defined_id: T.nilable(String),
          family: Symbol
        ).returns(T.attached_class)
      end
      def self.new(
        # Unique identifier for the transaction
        token:,
        # Transaction category
        category:,
        # ISO 8601 timestamp of when the transaction was created
        created:,
        # Transaction descriptor
        descriptor:,
        # Transfer direction
        direction:,
        # List of transaction events
        events:,
        # Financial account token
        financial_account_token:,
        # Transfer method
        method_:,
        # Method-specific attributes
        method_attributes:,
        # Pending amount in cents
        pending_amount:,
        # Account tokens related to a payment transaction
        related_account_tokens:,
        # Transaction result
        result:,
        # Settled amount in cents
        settled_amount:,
        # Transaction source
        source:,
        # The status of the transaction
        status:,
        # ISO 8601 timestamp of when the transaction was last updated
        updated:,
        # Token of the blockchain recipient the payout is sent to
        blockchain_recipient_token: nil,
        # Currency of the transaction in ISO 4217 format
        currency: nil,
        # Expected release date for the transaction
        expected_release_date: nil,
        # External bank account token
        external_bank_account_token: nil,
        # Key-value pairs for tagging resources. Tags allow you to associate arbitrary
        # metadata with a resource for your own purposes. A resource can have at most 50
        # tags, with keys up to 40 characters and values up to 500 characters
        tags: nil,
        type: nil,
        # User-defined identifier
        user_defined_id: nil,
        # PAYMENT - Payment Transaction
        family: :PAYMENT
      )
      end

      sig do
        override.returns(
          {
            token: String,
            category: Lithic::Payment::Category::TaggedSymbol,
            created: Time,
            descriptor: String,
            direction: Lithic::Payment::Direction::TaggedSymbol,
            events: T::Array[Lithic::Payment::Event],
            family: Symbol,
            financial_account_token: String,
            method_: Lithic::Payment::Method::TaggedSymbol,
            method_attributes: Lithic::Payment::MethodAttributes::Variants,
            pending_amount: Integer,
            related_account_tokens:
              T.nilable(Lithic::Payment::RelatedAccountTokens),
            result: Lithic::Payment::Result::TaggedSymbol,
            settled_amount: Integer,
            source: Lithic::Payment::Source::TaggedSymbol,
            status: Lithic::Payment::Status::TaggedSymbol,
            updated: Time,
            blockchain_recipient_token: T.nilable(String),
            currency: String,
            expected_release_date: T.nilable(Date),
            external_bank_account_token: T.nilable(String),
            tags: T::Hash[Symbol, String],
            type: Lithic::Payment::Type::TaggedSymbol,
            user_defined_id: T.nilable(String)
          }
        )
      end
      def to_hash
      end

      # Transaction category
      module Category
        extend Lithic::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Lithic::Payment::Category) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ACH = T.let(:ACH, Lithic::Payment::Category::TaggedSymbol)
        WIRE = T.let(:WIRE, Lithic::Payment::Category::TaggedSymbol)
        STABLECOIN = T.let(:STABLECOIN, Lithic::Payment::Category::TaggedSymbol)
        INTRA_BANK = T.let(:INTRA_BANK, Lithic::Payment::Category::TaggedSymbol)
        BALANCE_OR_FUNDING =
          T.let(:BALANCE_OR_FUNDING, Lithic::Payment::Category::TaggedSymbol)
        FEE = T.let(:FEE, Lithic::Payment::Category::TaggedSymbol)
        REWARD = T.let(:REWARD, Lithic::Payment::Category::TaggedSymbol)
        ADJUSTMENT = T.let(:ADJUSTMENT, Lithic::Payment::Category::TaggedSymbol)
        DERECOGNITION =
          T.let(:DERECOGNITION, Lithic::Payment::Category::TaggedSymbol)
        DISPUTE = T.let(:DISPUTE, Lithic::Payment::Category::TaggedSymbol)
        CARD = T.let(:CARD, Lithic::Payment::Category::TaggedSymbol)
        EXTERNAL_ACH =
          T.let(:EXTERNAL_ACH, Lithic::Payment::Category::TaggedSymbol)
        EXTERNAL_CHECK =
          T.let(:EXTERNAL_CHECK, Lithic::Payment::Category::TaggedSymbol)
        EXTERNAL_FEDNOW =
          T.let(:EXTERNAL_FEDNOW, Lithic::Payment::Category::TaggedSymbol)
        EXTERNAL_RTP =
          T.let(:EXTERNAL_RTP, Lithic::Payment::Category::TaggedSymbol)
        EXTERNAL_STABLECOIN =
          T.let(:EXTERNAL_STABLECOIN, Lithic::Payment::Category::TaggedSymbol)
        EXTERNAL_TRANSFER =
          T.let(:EXTERNAL_TRANSFER, Lithic::Payment::Category::TaggedSymbol)
        EXTERNAL_WIRE =
          T.let(:EXTERNAL_WIRE, Lithic::Payment::Category::TaggedSymbol)
        MANAGEMENT_ADJUSTMENT =
          T.let(:MANAGEMENT_ADJUSTMENT, Lithic::Payment::Category::TaggedSymbol)
        MANAGEMENT_DISPUTE =
          T.let(:MANAGEMENT_DISPUTE, Lithic::Payment::Category::TaggedSymbol)
        MANAGEMENT_FEE =
          T.let(:MANAGEMENT_FEE, Lithic::Payment::Category::TaggedSymbol)
        MANAGEMENT_REWARD =
          T.let(:MANAGEMENT_REWARD, Lithic::Payment::Category::TaggedSymbol)
        MANAGEMENT_DISBURSEMENT =
          T.let(
            :MANAGEMENT_DISBURSEMENT,
            Lithic::Payment::Category::TaggedSymbol
          )
        HOLD = T.let(:HOLD, Lithic::Payment::Category::TaggedSymbol)
        PROGRAM_FUNDING =
          T.let(:PROGRAM_FUNDING, Lithic::Payment::Category::TaggedSymbol)
        PROGRAM_TRANSFER =
          T.let(:PROGRAM_TRANSFER, Lithic::Payment::Category::TaggedSymbol)

        sig do
          override.returns(T::Array[Lithic::Payment::Category::TaggedSymbol])
        end
        def self.values
        end
      end

      # Transfer direction
      module Direction
        extend Lithic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Lithic::Payment::Direction) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREDIT = T.let(:CREDIT, Lithic::Payment::Direction::TaggedSymbol)
        DEBIT = T.let(:DEBIT, Lithic::Payment::Direction::TaggedSymbol)

        sig do
          override.returns(T::Array[Lithic::Payment::Direction::TaggedSymbol])
        end
        def self.values
        end
      end

      class Event < Lithic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Lithic::Payment::Event, Lithic::Internal::AnyHash)
          end

        # Globally unique identifier.
        sig { returns(String) }
        attr_accessor :token

        # Amount of the financial event that has been settled in the currency's smallest
        # unit (e.g., cents).
        sig { returns(Integer) }
        attr_accessor :amount

        # Date and time when the financial event occurred. UTC time zone.
        sig { returns(Time) }
        attr_accessor :created

        # APPROVED financial events were successful while DECLINED financial events were
        # declined by user, Lithic, or the network.
        sig { returns(Lithic::Payment::Event::Result::TaggedSymbol) }
        attr_accessor :result

        # Note: Inbound wire transfers are coming soon (availability varies by partner
        # bank). Wire-related event types below are a preview. To learn more, contact your
        # customer success manager.
        #
        # Event types:
        #
        # ACH events:
        #
        # - `ACH_ORIGINATION_INITIATED` - ACH origination received and pending
        #   approval/release from an ACH hold.
        # - `ACH_ORIGINATION_REVIEWED` - ACH origination has completed the review process.
        # - `ACH_ORIGINATION_SUBMITTED` - ACH origination file has been submitted and is
        #   awaiting acknowledgement from the Federal Reserve.
        # - `ACH_ORIGINATION_CANCELLED` - ACH origination has been cancelled.
        # - `ACH_ORIGINATION_PROCESSED` - ACH origination has been processed and sent to
        #   the Federal Reserve.
        # - `ACH_ORIGINATION_SETTLED` - ACH origination has settled.
        # - `ACH_ORIGINATION_RELEASED` - ACH origination released from pending to
        #   available balance.
        # - `ACH_ORIGINATION_REJECTED` - ACH origination was rejected and will not settle.
        # - `ACH_RECEIPT_PROCESSED` - ACH receipt pending release from an ACH holder.
        # - `ACH_RECEIPT_SETTLED` - ACH receipt funds have settled.
        # - `ACH_RECEIPT_RELEASED` - ACH receipt released from pending to available
        #   balance.
        # - `ACH_RECEIPT_RELEASED_EARLY` - ACH receipt released early from pending to
        #   available balance.
        # - `ACH_RETURN_INITIATED` - ACH initiated return for an ACH receipt.
        # - `ACH_RETURN_PROCESSED` - ACH receipt returned by the Receiving Depository
        #   Financial Institution.
        # - `ACH_RETURN_SETTLED` - ACH return settled by the Receiving Depository
        #   Financial Institution.
        # - `ACH_RETURN_REJECTED` - ACH return was rejected by the Receiving Depository
        #   Financial Institution.
        #
        # Wire transfer events:
        #
        # - `WIRE_TRANSFER_INBOUND_RECEIVED` - Inbound wire transfer received from the
        #   Federal Reserve and pending release to available balance.
        # - `WIRE_TRANSFER_INBOUND_SETTLED` - Inbound wire transfer funds released from
        #   pending to available balance.
        # - `WIRE_TRANSFER_INBOUND_BLOCKED` - Inbound wire transfer blocked and funds
        #   frozen for regulatory review.
        #
        # Wire return events:
        #
        # - `WIRE_RETURN_OUTBOUND_INITIATED` - Outbound wire return initiated to return
        #   funds from an inbound wire transfer.
        # - `WIRE_RETURN_OUTBOUND_SENT` - Outbound wire return sent to the Federal Reserve
        #   and pending acceptance.
        # - `WIRE_RETURN_OUTBOUND_SETTLED` - Outbound wire return accepted by the Federal
        #   Reserve and funds returned to sender.
        # - `WIRE_RETURN_OUTBOUND_REJECTED` - Outbound wire return rejected by the Federal
        #   Reserve.
        #
        # Stablecoin events:
        #
        # - `STABLECOIN_RECEIVED` - Stablecoin pay-in received on-chain and pending
        #   release to available balance.
        # - `STABLECOIN_INITIATED` - Stablecoin withdrawal initiated, with the funds
        #   placed on hold.
        # - `STABLECOIN_REVIEWED` - Stablecoin pay-in or withdrawal has completed the
        #   review process.
        # - `STABLECOIN_SENT` - Stablecoin withdrawal accepted for on-chain submission to
        #   the destination address, and pending confirmation.
        # - `STABLECOIN_SETTLED` - Stablecoin pay-in funds released to available balance,
        #   or stablecoin withdrawal confirmed on-chain.
        # - `STABLECOIN_REJECTED` - Stablecoin withdrawal failed and the hold placed at
        #   initiation has been reversed.
        sig { returns(Lithic::Payment::Event::Type::TaggedSymbol) }
        attr_accessor :type

        # More detailed reasons for the event
        sig do
          returns(
            T.nilable(
              T::Array[Lithic::Payment::Event::DetailedResult::TaggedSymbol]
            )
          )
        end
        attr_reader :detailed_results

        sig do
          params(
            detailed_results:
              T::Array[Lithic::Payment::Event::DetailedResult::OrSymbol]
          ).void
        end
        attr_writer :detailed_results

        # Payment event external ID. For ACH transactions, this is the ACH trace number.
        # For inbound wire transfers, this is the IMAD (Input Message Accountability
        # Data). For stablecoin payments, this is the on-chain transaction hash of the
        # transfer; it is present on events that reflect on-chain activity and null on
        # internal lifecycle events.
        sig { returns(T.nilable(String)) }
        attr_accessor :external_id

        # Note: Inbound wire transfers are coming soon (availability varies by partner
        # bank). Wire-related fields below are a preview. To learn more, contact your
        # customer success manager.
        #
        # Payment Event
        sig do
          params(
            token: String,
            amount: Integer,
            created: Time,
            result: Lithic::Payment::Event::Result::OrSymbol,
            type: Lithic::Payment::Event::Type::OrSymbol,
            detailed_results:
              T::Array[Lithic::Payment::Event::DetailedResult::OrSymbol],
            external_id: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Globally unique identifier.
          token:,
          # Amount of the financial event that has been settled in the currency's smallest
          # unit (e.g., cents).
          amount:,
          # Date and time when the financial event occurred. UTC time zone.
          created:,
          # APPROVED financial events were successful while DECLINED financial events were
          # declined by user, Lithic, or the network.
          result:,
          # Note: Inbound wire transfers are coming soon (availability varies by partner
          # bank). Wire-related event types below are a preview. To learn more, contact your
          # customer success manager.
          #
          # Event types:
          #
          # ACH events:
          #
          # - `ACH_ORIGINATION_INITIATED` - ACH origination received and pending
          #   approval/release from an ACH hold.
          # - `ACH_ORIGINATION_REVIEWED` - ACH origination has completed the review process.
          # - `ACH_ORIGINATION_SUBMITTED` - ACH origination file has been submitted and is
          #   awaiting acknowledgement from the Federal Reserve.
          # - `ACH_ORIGINATION_CANCELLED` - ACH origination has been cancelled.
          # - `ACH_ORIGINATION_PROCESSED` - ACH origination has been processed and sent to
          #   the Federal Reserve.
          # - `ACH_ORIGINATION_SETTLED` - ACH origination has settled.
          # - `ACH_ORIGINATION_RELEASED` - ACH origination released from pending to
          #   available balance.
          # - `ACH_ORIGINATION_REJECTED` - ACH origination was rejected and will not settle.
          # - `ACH_RECEIPT_PROCESSED` - ACH receipt pending release from an ACH holder.
          # - `ACH_RECEIPT_SETTLED` - ACH receipt funds have settled.
          # - `ACH_RECEIPT_RELEASED` - ACH receipt released from pending to available
          #   balance.
          # - `ACH_RECEIPT_RELEASED_EARLY` - ACH receipt released early from pending to
          #   available balance.
          # - `ACH_RETURN_INITIATED` - ACH initiated return for an ACH receipt.
          # - `ACH_RETURN_PROCESSED` - ACH receipt returned by the Receiving Depository
          #   Financial Institution.
          # - `ACH_RETURN_SETTLED` - ACH return settled by the Receiving Depository
          #   Financial Institution.
          # - `ACH_RETURN_REJECTED` - ACH return was rejected by the Receiving Depository
          #   Financial Institution.
          #
          # Wire transfer events:
          #
          # - `WIRE_TRANSFER_INBOUND_RECEIVED` - Inbound wire transfer received from the
          #   Federal Reserve and pending release to available balance.
          # - `WIRE_TRANSFER_INBOUND_SETTLED` - Inbound wire transfer funds released from
          #   pending to available balance.
          # - `WIRE_TRANSFER_INBOUND_BLOCKED` - Inbound wire transfer blocked and funds
          #   frozen for regulatory review.
          #
          # Wire return events:
          #
          # - `WIRE_RETURN_OUTBOUND_INITIATED` - Outbound wire return initiated to return
          #   funds from an inbound wire transfer.
          # - `WIRE_RETURN_OUTBOUND_SENT` - Outbound wire return sent to the Federal Reserve
          #   and pending acceptance.
          # - `WIRE_RETURN_OUTBOUND_SETTLED` - Outbound wire return accepted by the Federal
          #   Reserve and funds returned to sender.
          # - `WIRE_RETURN_OUTBOUND_REJECTED` - Outbound wire return rejected by the Federal
          #   Reserve.
          #
          # Stablecoin events:
          #
          # - `STABLECOIN_RECEIVED` - Stablecoin pay-in received on-chain and pending
          #   release to available balance.
          # - `STABLECOIN_INITIATED` - Stablecoin withdrawal initiated, with the funds
          #   placed on hold.
          # - `STABLECOIN_REVIEWED` - Stablecoin pay-in or withdrawal has completed the
          #   review process.
          # - `STABLECOIN_SENT` - Stablecoin withdrawal accepted for on-chain submission to
          #   the destination address, and pending confirmation.
          # - `STABLECOIN_SETTLED` - Stablecoin pay-in funds released to available balance,
          #   or stablecoin withdrawal confirmed on-chain.
          # - `STABLECOIN_REJECTED` - Stablecoin withdrawal failed and the hold placed at
          #   initiation has been reversed.
          type:,
          # More detailed reasons for the event
          detailed_results: nil,
          # Payment event external ID. For ACH transactions, this is the ACH trace number.
          # For inbound wire transfers, this is the IMAD (Input Message Accountability
          # Data). For stablecoin payments, this is the on-chain transaction hash of the
          # transfer; it is present on events that reflect on-chain activity and null on
          # internal lifecycle events.
          external_id: nil
        )
        end

        sig do
          override.returns(
            {
              token: String,
              amount: Integer,
              created: Time,
              result: Lithic::Payment::Event::Result::TaggedSymbol,
              type: Lithic::Payment::Event::Type::TaggedSymbol,
              detailed_results:
                T::Array[Lithic::Payment::Event::DetailedResult::TaggedSymbol],
              external_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        # APPROVED financial events were successful while DECLINED financial events were
        # declined by user, Lithic, or the network.
        module Result
          extend Lithic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Lithic::Payment::Event::Result) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          APPROVED =
            T.let(:APPROVED, Lithic::Payment::Event::Result::TaggedSymbol)
          DECLINED =
            T.let(:DECLINED, Lithic::Payment::Event::Result::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Lithic::Payment::Event::Result::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Note: Inbound wire transfers are coming soon (availability varies by partner
        # bank). Wire-related event types below are a preview. To learn more, contact your
        # customer success manager.
        #
        # Event types:
        #
        # ACH events:
        #
        # - `ACH_ORIGINATION_INITIATED` - ACH origination received and pending
        #   approval/release from an ACH hold.
        # - `ACH_ORIGINATION_REVIEWED` - ACH origination has completed the review process.
        # - `ACH_ORIGINATION_SUBMITTED` - ACH origination file has been submitted and is
        #   awaiting acknowledgement from the Federal Reserve.
        # - `ACH_ORIGINATION_CANCELLED` - ACH origination has been cancelled.
        # - `ACH_ORIGINATION_PROCESSED` - ACH origination has been processed and sent to
        #   the Federal Reserve.
        # - `ACH_ORIGINATION_SETTLED` - ACH origination has settled.
        # - `ACH_ORIGINATION_RELEASED` - ACH origination released from pending to
        #   available balance.
        # - `ACH_ORIGINATION_REJECTED` - ACH origination was rejected and will not settle.
        # - `ACH_RECEIPT_PROCESSED` - ACH receipt pending release from an ACH holder.
        # - `ACH_RECEIPT_SETTLED` - ACH receipt funds have settled.
        # - `ACH_RECEIPT_RELEASED` - ACH receipt released from pending to available
        #   balance.
        # - `ACH_RECEIPT_RELEASED_EARLY` - ACH receipt released early from pending to
        #   available balance.
        # - `ACH_RETURN_INITIATED` - ACH initiated return for an ACH receipt.
        # - `ACH_RETURN_PROCESSED` - ACH receipt returned by the Receiving Depository
        #   Financial Institution.
        # - `ACH_RETURN_SETTLED` - ACH return settled by the Receiving Depository
        #   Financial Institution.
        # - `ACH_RETURN_REJECTED` - ACH return was rejected by the Receiving Depository
        #   Financial Institution.
        #
        # Wire transfer events:
        #
        # - `WIRE_TRANSFER_INBOUND_RECEIVED` - Inbound wire transfer received from the
        #   Federal Reserve and pending release to available balance.
        # - `WIRE_TRANSFER_INBOUND_SETTLED` - Inbound wire transfer funds released from
        #   pending to available balance.
        # - `WIRE_TRANSFER_INBOUND_BLOCKED` - Inbound wire transfer blocked and funds
        #   frozen for regulatory review.
        #
        # Wire return events:
        #
        # - `WIRE_RETURN_OUTBOUND_INITIATED` - Outbound wire return initiated to return
        #   funds from an inbound wire transfer.
        # - `WIRE_RETURN_OUTBOUND_SENT` - Outbound wire return sent to the Federal Reserve
        #   and pending acceptance.
        # - `WIRE_RETURN_OUTBOUND_SETTLED` - Outbound wire return accepted by the Federal
        #   Reserve and funds returned to sender.
        # - `WIRE_RETURN_OUTBOUND_REJECTED` - Outbound wire return rejected by the Federal
        #   Reserve.
        #
        # Stablecoin events:
        #
        # - `STABLECOIN_RECEIVED` - Stablecoin pay-in received on-chain and pending
        #   release to available balance.
        # - `STABLECOIN_INITIATED` - Stablecoin withdrawal initiated, with the funds
        #   placed on hold.
        # - `STABLECOIN_REVIEWED` - Stablecoin pay-in or withdrawal has completed the
        #   review process.
        # - `STABLECOIN_SENT` - Stablecoin withdrawal accepted for on-chain submission to
        #   the destination address, and pending confirmation.
        # - `STABLECOIN_SETTLED` - Stablecoin pay-in funds released to available balance,
        #   or stablecoin withdrawal confirmed on-chain.
        # - `STABLECOIN_REJECTED` - Stablecoin withdrawal failed and the hold placed at
        #   initiation has been reversed.
        module Type
          extend Lithic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Lithic::Payment::Event::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          ACH_ORIGINATION_CANCELLED =
            T.let(
              :ACH_ORIGINATION_CANCELLED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_ORIGINATION_INITIATED =
            T.let(
              :ACH_ORIGINATION_INITIATED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_ORIGINATION_PROCESSED =
            T.let(
              :ACH_ORIGINATION_PROCESSED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_ORIGINATION_REJECTED =
            T.let(
              :ACH_ORIGINATION_REJECTED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_ORIGINATION_RELEASED =
            T.let(
              :ACH_ORIGINATION_RELEASED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_ORIGINATION_REVIEWED =
            T.let(
              :ACH_ORIGINATION_REVIEWED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_ORIGINATION_SETTLED =
            T.let(
              :ACH_ORIGINATION_SETTLED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_ORIGINATION_SUBMITTED =
            T.let(
              :ACH_ORIGINATION_SUBMITTED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RECEIPT_PROCESSED =
            T.let(
              :ACH_RECEIPT_PROCESSED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RECEIPT_RELEASED =
            T.let(
              :ACH_RECEIPT_RELEASED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RECEIPT_RELEASED_EARLY =
            T.let(
              :ACH_RECEIPT_RELEASED_EARLY,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RECEIPT_SETTLED =
            T.let(
              :ACH_RECEIPT_SETTLED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RETURN_INITIATED =
            T.let(
              :ACH_RETURN_INITIATED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RETURN_PROCESSED =
            T.let(
              :ACH_RETURN_PROCESSED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RETURN_REJECTED =
            T.let(
              :ACH_RETURN_REJECTED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          ACH_RETURN_SETTLED =
            T.let(
              :ACH_RETURN_SETTLED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          WIRE_TRANSFER_INBOUND_RECEIVED =
            T.let(
              :WIRE_TRANSFER_INBOUND_RECEIVED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          WIRE_TRANSFER_INBOUND_SETTLED =
            T.let(
              :WIRE_TRANSFER_INBOUND_SETTLED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          WIRE_TRANSFER_INBOUND_BLOCKED =
            T.let(
              :WIRE_TRANSFER_INBOUND_BLOCKED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          WIRE_RETURN_OUTBOUND_INITIATED =
            T.let(
              :WIRE_RETURN_OUTBOUND_INITIATED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          WIRE_RETURN_OUTBOUND_SENT =
            T.let(
              :WIRE_RETURN_OUTBOUND_SENT,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          WIRE_RETURN_OUTBOUND_SETTLED =
            T.let(
              :WIRE_RETURN_OUTBOUND_SETTLED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          WIRE_RETURN_OUTBOUND_REJECTED =
            T.let(
              :WIRE_RETURN_OUTBOUND_REJECTED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          STABLECOIN_RECEIVED =
            T.let(
              :STABLECOIN_RECEIVED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          STABLECOIN_INITIATED =
            T.let(
              :STABLECOIN_INITIATED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          STABLECOIN_REVIEWED =
            T.let(
              :STABLECOIN_REVIEWED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          STABLECOIN_SENT =
            T.let(:STABLECOIN_SENT, Lithic::Payment::Event::Type::TaggedSymbol)
          STABLECOIN_SETTLED =
            T.let(
              :STABLECOIN_SETTLED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )
          STABLECOIN_REJECTED =
            T.let(
              :STABLECOIN_REJECTED,
              Lithic::Payment::Event::Type::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Lithic::Payment::Event::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        module DetailedResult
          extend Lithic::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Lithic::Payment::Event::DetailedResult)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          APPROVED =
            T.let(
              :APPROVED,
              Lithic::Payment::Event::DetailedResult::TaggedSymbol
            )
          DECLINED =
            T.let(
              :DECLINED,
              Lithic::Payment::Event::DetailedResult::TaggedSymbol
            )
          FUNDS_INSUFFICIENT =
            T.let(
              :FUNDS_INSUFFICIENT,
              Lithic::Payment::Event::DetailedResult::TaggedSymbol
            )
          ACCOUNT_INVALID =
            T.let(
              :ACCOUNT_INVALID,
              Lithic::Payment::Event::DetailedResult::TaggedSymbol
            )
          PROGRAM_TRANSACTION_LIMIT_EXCEEDED =
            T.let(
              :PROGRAM_TRANSACTION_LIMIT_EXCEEDED,
              Lithic::Payment::Event::DetailedResult::TaggedSymbol
            )
          PROGRAM_DAILY_LIMIT_EXCEEDED =
            T.let(
              :PROGRAM_DAILY_LIMIT_EXCEEDED,
              Lithic::Payment::Event::DetailedResult::TaggedSymbol
            )
          PROGRAM_MONTHLY_LIMIT_EXCEEDED =
            T.let(
              :PROGRAM_MONTHLY_LIMIT_EXCEEDED,
              Lithic::Payment::Event::DetailedResult::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Lithic::Payment::Event::DetailedResult::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      # Transfer method
      module Method
        extend Lithic::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Lithic::Payment::Method) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ACH_NEXT_DAY =
          T.let(:ACH_NEXT_DAY, Lithic::Payment::Method::TaggedSymbol)
        ACH_SAME_DAY =
          T.let(:ACH_SAME_DAY, Lithic::Payment::Method::TaggedSymbol)
        WIRE = T.let(:WIRE, Lithic::Payment::Method::TaggedSymbol)
        STABLECOIN = T.let(:STABLECOIN, Lithic::Payment::Method::TaggedSymbol)

        sig do
          override.returns(T::Array[Lithic::Payment::Method::TaggedSymbol])
        end
        def self.values
        end
      end

      # Method-specific attributes
      module MethodAttributes
        extend Lithic::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Lithic::Payment::MethodAttributes::ACHMethodAttributes,
              Lithic::Payment::MethodAttributes::WireMethodAttributes,
              Lithic::Payment::MethodAttributes::StablecoinMethodAttributes
            )
          end

        class ACHMethodAttributes < Lithic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Lithic::Payment::MethodAttributes::ACHMethodAttributes,
                Lithic::Internal::AnyHash
              )
            end

          # SEC code for ACH transaction
          sig do
            returns(
              Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
            )
          end
          attr_accessor :sec_code

          # Number of days the ACH transaction is on hold
          sig { returns(T.nilable(Integer)) }
          attr_accessor :ach_hold_period

          # Addenda information
          sig { returns(T.nilable(String)) }
          attr_accessor :addenda

          # Company ID for the ACH transaction
          sig { returns(T.nilable(String)) }
          attr_accessor :company_id

          # Value to override the configured company name with. Can only be used if allowed
          # to override
          sig { returns(T.nilable(String)) }
          attr_accessor :override_company_name

          # Receipt routing number
          sig { returns(T.nilable(String)) }
          attr_accessor :receipt_routing_number

          # Name of the recipient on ACH receipts. Reflects the originating bank's record
          sig { returns(T.nilable(String)) }
          attr_accessor :recipient_name

          # Number of retries attempted
          sig { returns(T.nilable(Integer)) }
          attr_accessor :retries

          # Return reason code if the transaction was returned
          sig { returns(T.nilable(String)) }
          attr_accessor :return_reason_code

          # Trace numbers for the ACH transaction
          sig { returns(T.nilable(T::Array[String])) }
          attr_reader :trace_numbers

          sig { params(trace_numbers: T::Array[String]).void }
          attr_writer :trace_numbers

          sig do
            params(
              sec_code:
                Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::OrSymbol,
              ach_hold_period: T.nilable(Integer),
              addenda: T.nilable(String),
              company_id: T.nilable(String),
              override_company_name: T.nilable(String),
              receipt_routing_number: T.nilable(String),
              recipient_name: T.nilable(String),
              retries: T.nilable(Integer),
              return_reason_code: T.nilable(String),
              trace_numbers: T::Array[String]
            ).returns(T.attached_class)
          end
          def self.new(
            # SEC code for ACH transaction
            sec_code:,
            # Number of days the ACH transaction is on hold
            ach_hold_period: nil,
            # Addenda information
            addenda: nil,
            # Company ID for the ACH transaction
            company_id: nil,
            # Value to override the configured company name with. Can only be used if allowed
            # to override
            override_company_name: nil,
            # Receipt routing number
            receipt_routing_number: nil,
            # Name of the recipient on ACH receipts. Reflects the originating bank's record
            recipient_name: nil,
            # Number of retries attempted
            retries: nil,
            # Return reason code if the transaction was returned
            return_reason_code: nil,
            # Trace numbers for the ACH transaction
            trace_numbers: nil
          )
          end

          sig do
            override.returns(
              {
                sec_code:
                  Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol,
                ach_hold_period: T.nilable(Integer),
                addenda: T.nilable(String),
                company_id: T.nilable(String),
                override_company_name: T.nilable(String),
                receipt_routing_number: T.nilable(String),
                recipient_name: T.nilable(String),
                retries: T.nilable(Integer),
                return_reason_code: T.nilable(String),
                trace_numbers: T::Array[String]
              }
            )
          end
          def to_hash
          end

          # SEC code for ACH transaction
          module SecCode
            extend Lithic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            CCD =
              T.let(
                :CCD,
                Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
              )
            PPD =
              T.let(
                :PPD,
                Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
              )
            WEB =
              T.let(
                :WEB,
                Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
              )
            TEL =
              T.let(
                :TEL,
                Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
              )
            CIE =
              T.let(
                :CIE,
                Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
              )
            CTX =
              T.let(
                :CTX,
                Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Lithic::Payment::MethodAttributes::ACHMethodAttributes::SecCode::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class WireMethodAttributes < Lithic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Lithic::Payment::MethodAttributes::WireMethodAttributes,
                Lithic::Internal::AnyHash
              )
            end

          # Type of wire message
          sig { returns(T.nilable(String)) }
          attr_accessor :wire_message_type

          # Type of wire transfer
          sig do
            returns(
              Lithic::Payment::MethodAttributes::WireMethodAttributes::WireNetwork::TaggedSymbol
            )
          end
          attr_accessor :wire_network

          sig { returns(T.nilable(Lithic::WirePartyDetails)) }
          attr_reader :creditor

          sig { params(creditor: Lithic::WirePartyDetails::OrHash).void }
          attr_writer :creditor

          sig { returns(T.nilable(Lithic::WirePartyDetails)) }
          attr_reader :debtor

          sig { params(debtor: Lithic::WirePartyDetails::OrHash).void }
          attr_writer :debtor

          # Point to point reference identifier, as assigned by the instructing party, used
          # for tracking the message through the Fedwire system
          sig { returns(T.nilable(String)) }
          attr_accessor :message_id

          # Payment details or invoice reference
          sig { returns(T.nilable(String)) }
          attr_accessor :remittance_information

          sig do
            params(
              wire_message_type: T.nilable(String),
              wire_network:
                Lithic::Payment::MethodAttributes::WireMethodAttributes::WireNetwork::OrSymbol,
              creditor: Lithic::WirePartyDetails::OrHash,
              debtor: Lithic::WirePartyDetails::OrHash,
              message_id: T.nilable(String),
              remittance_information: T.nilable(String)
            ).returns(T.attached_class)
          end
          def self.new(
            # Type of wire message
            wire_message_type:,
            # Type of wire transfer
            wire_network:,
            creditor: nil,
            debtor: nil,
            # Point to point reference identifier, as assigned by the instructing party, used
            # for tracking the message through the Fedwire system
            message_id: nil,
            # Payment details or invoice reference
            remittance_information: nil
          )
          end

          sig do
            override.returns(
              {
                wire_message_type: T.nilable(String),
                wire_network:
                  Lithic::Payment::MethodAttributes::WireMethodAttributes::WireNetwork::TaggedSymbol,
                creditor: Lithic::WirePartyDetails,
                debtor: Lithic::WirePartyDetails,
                message_id: T.nilable(String),
                remittance_information: T.nilable(String)
              }
            )
          end
          def to_hash
          end

          # Type of wire transfer
          module WireNetwork
            extend Lithic::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  Lithic::Payment::MethodAttributes::WireMethodAttributes::WireNetwork
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FEDWIRE =
              T.let(
                :FEDWIRE,
                Lithic::Payment::MethodAttributes::WireMethodAttributes::WireNetwork::TaggedSymbol
              )
            SWIFT =
              T.let(
                :SWIFT,
                Lithic::Payment::MethodAttributes::WireMethodAttributes::WireNetwork::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Lithic::Payment::MethodAttributes::WireMethodAttributes::WireNetwork::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class StablecoinMethodAttributes < Lithic::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Lithic::Payment::MethodAttributes::StablecoinMethodAttributes,
                Lithic::Internal::AnyHash
              )
            end

          # Blockchain the stablecoin transfer settled on
          sig { returns(String) }
          attr_accessor :chain

          # On-chain transaction hash of the transfer. Null until the transfer has settled
          # on chain
          sig { returns(T.nilable(String)) }
          attr_accessor :transaction_hash

          sig do
            params(chain: String, transaction_hash: T.nilable(String)).returns(
              T.attached_class
            )
          end
          def self.new(
            # Blockchain the stablecoin transfer settled on
            chain:,
            # On-chain transaction hash of the transfer. Null until the transfer has settled
            # on chain
            transaction_hash: nil
          )
          end

          sig do
            override.returns(
              { chain: String, transaction_hash: T.nilable(String) }
            )
          end
          def to_hash
          end
        end

        sig do
          override.returns(
            T::Array[Lithic::Payment::MethodAttributes::Variants]
          )
        end
        def self.variants
        end
      end

      class RelatedAccountTokens < Lithic::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Lithic::Payment::RelatedAccountTokens,
              Lithic::Internal::AnyHash
            )
          end

        # Globally unique identifier for the account
        sig { returns(T.nilable(String)) }
        attr_accessor :account_token

        # Globally unique identifier for the business account
        sig { returns(T.nilable(String)) }
        attr_accessor :business_account_token

        # Account tokens related to a payment transaction
        sig do
          params(
            account_token: T.nilable(String),
            business_account_token: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Globally unique identifier for the account
          account_token:,
          # Globally unique identifier for the business account
          business_account_token:
        )
        end

        sig do
          override.returns(
            {
              account_token: T.nilable(String),
              business_account_token: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      # Transaction result
      module Result
        extend Lithic::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Lithic::Payment::Result) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        APPROVED = T.let(:APPROVED, Lithic::Payment::Result::TaggedSymbol)
        DECLINED = T.let(:DECLINED, Lithic::Payment::Result::TaggedSymbol)

        sig do
          override.returns(T::Array[Lithic::Payment::Result::TaggedSymbol])
        end
        def self.values
        end
      end

      # Transaction source
      module Source
        extend Lithic::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Lithic::Payment::Source) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        LITHIC = T.let(:LITHIC, Lithic::Payment::Source::TaggedSymbol)
        EXTERNAL = T.let(:EXTERNAL, Lithic::Payment::Source::TaggedSymbol)
        CUSTOMER = T.let(:CUSTOMER, Lithic::Payment::Source::TaggedSymbol)

        sig do
          override.returns(T::Array[Lithic::Payment::Source::TaggedSymbol])
        end
        def self.values
        end
      end

      # The status of the transaction
      module Status
        extend Lithic::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Lithic::Payment::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PENDING = T.let(:PENDING, Lithic::Payment::Status::TaggedSymbol)
        SETTLED = T.let(:SETTLED, Lithic::Payment::Status::TaggedSymbol)
        DECLINED = T.let(:DECLINED, Lithic::Payment::Status::TaggedSymbol)
        REVERSED = T.let(:REVERSED, Lithic::Payment::Status::TaggedSymbol)
        CANCELED = T.let(:CANCELED, Lithic::Payment::Status::TaggedSymbol)
        RETURNED = T.let(:RETURNED, Lithic::Payment::Status::TaggedSymbol)

        sig do
          override.returns(T::Array[Lithic::Payment::Status::TaggedSymbol])
        end
        def self.values
        end
      end

      module Type
        extend Lithic::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Lithic::Payment::Type) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ORIGINATION_CREDIT =
          T.let(:ORIGINATION_CREDIT, Lithic::Payment::Type::TaggedSymbol)
        ORIGINATION_DEBIT =
          T.let(:ORIGINATION_DEBIT, Lithic::Payment::Type::TaggedSymbol)
        RECEIPT_CREDIT =
          T.let(:RECEIPT_CREDIT, Lithic::Payment::Type::TaggedSymbol)
        RECEIPT_DEBIT =
          T.let(:RECEIPT_DEBIT, Lithic::Payment::Type::TaggedSymbol)
        WIRE_INBOUND_PAYMENT =
          T.let(:WIRE_INBOUND_PAYMENT, Lithic::Payment::Type::TaggedSymbol)
        WIRE_INBOUND_ADMIN =
          T.let(:WIRE_INBOUND_ADMIN, Lithic::Payment::Type::TaggedSymbol)
        WIRE_OUTBOUND_PAYMENT =
          T.let(:WIRE_OUTBOUND_PAYMENT, Lithic::Payment::Type::TaggedSymbol)
        WIRE_OUTBOUND_ADMIN =
          T.let(:WIRE_OUTBOUND_ADMIN, Lithic::Payment::Type::TaggedSymbol)
        WIRE_INBOUND_DRAWDOWN_REQUEST =
          T.let(
            :WIRE_INBOUND_DRAWDOWN_REQUEST,
            Lithic::Payment::Type::TaggedSymbol
          )
        STABLECOIN_INBOUND =
          T.let(:STABLECOIN_INBOUND, Lithic::Payment::Type::TaggedSymbol)
        STABLECOIN_OUTBOUND =
          T.let(:STABLECOIN_OUTBOUND, Lithic::Payment::Type::TaggedSymbol)

        sig { override.returns(T::Array[Lithic::Payment::Type::TaggedSymbol]) }
        def self.values
        end
      end
    end
  end
end
