# frozen_string_literal: true

module Lithic
  module Models
    module FinancialAccounts
      module Statements
        class StatementLineItems < Lithic::Internal::Type::BaseModel
          # @!attribute data
          #
          #   @return [Array<Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data>]
          required :data,
                   -> { Lithic::Internal::Type::ArrayOf[Lithic::FinancialAccounts::Statements::StatementLineItems::Data] }

          # @!attribute has_more
          #
          #   @return [Boolean]
          required :has_more, Lithic::Internal::Type::Boolean

          # @!method initialize(data:, has_more:)
          #   @param data [Array<Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data>]
          #   @param has_more [Boolean]

          class Data < Lithic::Internal::Type::BaseModel
            # @!attribute token
            #   Globally unique identifier for a Statement Line Item
            #
            #   @return [String]
            required :token, String

            # @!attribute amount
            #   Transaction amount in cents
            #
            #   @return [Integer]
            required :amount, Integer

            # @!attribute category
            #   Note: Inbound wire transfers are coming soon (availability varies by partner
            #   bank). The WIRE category is a preview. To learn more, contact your customer
            #   success manager.
            #
            #   @return [Symbol, Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data::Category]
            required :category, enum: -> { Lithic::FinancialAccounts::Statements::StatementLineItems::Data::Category }

            # @!attribute created
            #   Timestamp of when the line item was generated
            #
            #   @return [Time]
            required :created, Time

            # @!attribute currency
            #   3-character alphabetic ISO 4217 code for the settling currency of the
            #   transaction
            #
            #   @return [String]
            required :currency, String

            # @!attribute effective_date
            #   Date that the transaction effected the account balance
            #
            #   @return [Date]
            required :effective_date, Date

            # @!attribute event_type
            #
            #   @return [Symbol, Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data::EventType]
            required :event_type,
                     enum: -> { Lithic::FinancialAccounts::Statements::StatementLineItems::Data::EventType }

            # @!attribute financial_account_token
            #   Globally unique identifier for a financial account
            #
            #   @return [String]
            required :financial_account_token, String

            # @!attribute financial_transaction_event_token
            #   Globally unique identifier for a financial transaction event
            #
            #   @return [String]
            required :financial_transaction_event_token, String

            # @!attribute financial_transaction_token
            #   Globally unique identifier for a financial transaction
            #
            #   @return [String]
            required :financial_transaction_token, String

            # @!attribute card_token
            #   Globally unique identifier for a card
            #
            #   @return [String, nil]
            optional :card_token, String, nil?: true

            # @!attribute descriptor
            #
            #   @return [String, nil]
            optional :descriptor, String

            # @!attribute event_subtype
            #   Subtype of the event that generated the line items
            #
            #   @return [String, nil]
            optional :event_subtype, String, nil?: true

            # @!attribute loan_tape_date
            #   Date of the loan tape that generated this line item
            #
            #   @return [Date, nil]
            optional :loan_tape_date, Date, nil?: true

            # @!method initialize(token:, amount:, category:, created:, currency:, effective_date:, event_type:, financial_account_token:, financial_transaction_event_token:, financial_transaction_token:, card_token: nil, descriptor: nil, event_subtype: nil, loan_tape_date: nil)
            #   Some parameter documentations has been truncated, see
            #   {Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data} for
            #   more details.
            #
            #   @param token [String] Globally unique identifier for a Statement Line Item
            #
            #   @param amount [Integer] Transaction amount in cents
            #
            #   @param category [Symbol, Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data::Category] Note: Inbound wire transfers are coming soon (availability varies by partner ban
            #
            #   @param created [Time] Timestamp of when the line item was generated
            #
            #   @param currency [String] 3-character alphabetic ISO 4217 code for the settling currency of the transactio
            #
            #   @param effective_date [Date] Date that the transaction effected the account balance
            #
            #   @param event_type [Symbol, Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data::EventType]
            #
            #   @param financial_account_token [String] Globally unique identifier for a financial account
            #
            #   @param financial_transaction_event_token [String] Globally unique identifier for a financial transaction event
            #
            #   @param financial_transaction_token [String] Globally unique identifier for a financial transaction
            #
            #   @param card_token [String, nil] Globally unique identifier for a card
            #
            #   @param descriptor [String]
            #
            #   @param event_subtype [String, nil] Subtype of the event that generated the line items
            #
            #   @param loan_tape_date [Date, nil] Date of the loan tape that generated this line item

            # Note: Inbound wire transfers are coming soon (availability varies by partner
            # bank). The WIRE category is a preview. To learn more, contact your customer
            # success manager.
            #
            # @see Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data#category
            module Category
              extend Lithic::Internal::Type::Enum

              ACH = :ACH
              WIRE = :WIRE
              STABLECOIN = :STABLECOIN
              INTRA_BANK = :INTRA_BANK
              BALANCE_OR_FUNDING = :BALANCE_OR_FUNDING
              FEE = :FEE
              REWARD = :REWARD
              ADJUSTMENT = :ADJUSTMENT
              DERECOGNITION = :DERECOGNITION
              DISPUTE = :DISPUTE
              CARD = :CARD
              EXTERNAL_ACH = :EXTERNAL_ACH
              EXTERNAL_CHECK = :EXTERNAL_CHECK
              EXTERNAL_FEDNOW = :EXTERNAL_FEDNOW
              EXTERNAL_RTP = :EXTERNAL_RTP
              EXTERNAL_STABLECOIN = :EXTERNAL_STABLECOIN
              EXTERNAL_TRANSFER = :EXTERNAL_TRANSFER
              EXTERNAL_WIRE = :EXTERNAL_WIRE
              MANAGEMENT_ADJUSTMENT = :MANAGEMENT_ADJUSTMENT
              MANAGEMENT_DISPUTE = :MANAGEMENT_DISPUTE
              MANAGEMENT_FEE = :MANAGEMENT_FEE
              MANAGEMENT_REWARD = :MANAGEMENT_REWARD
              MANAGEMENT_DISBURSEMENT = :MANAGEMENT_DISBURSEMENT
              HOLD = :HOLD
              PROGRAM_FUNDING = :PROGRAM_FUNDING
              PROGRAM_TRANSFER = :PROGRAM_TRANSFER

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Lithic::Models::FinancialAccounts::Statements::StatementLineItems::Data#event_type
            module EventType
              extend Lithic::Internal::Type::Enum

              ACH_ORIGINATION_CANCELLED = :ACH_ORIGINATION_CANCELLED
              ACH_ORIGINATION_INITIATED = :ACH_ORIGINATION_INITIATED
              ACH_ORIGINATION_PROCESSED = :ACH_ORIGINATION_PROCESSED
              ACH_ORIGINATION_RELEASED = :ACH_ORIGINATION_RELEASED
              ACH_ORIGINATION_REJECTED = :ACH_ORIGINATION_REJECTED
              ACH_ORIGINATION_REVIEWED = :ACH_ORIGINATION_REVIEWED
              ACH_ORIGINATION_SETTLED = :ACH_ORIGINATION_SETTLED
              ACH_ORIGINATION_SUBMITTED = :ACH_ORIGINATION_SUBMITTED
              ACH_RECEIPT_PROCESSED = :ACH_RECEIPT_PROCESSED
              ACH_RECEIPT_RELEASED = :ACH_RECEIPT_RELEASED
              ACH_RECEIPT_SETTLED = :ACH_RECEIPT_SETTLED
              ACH_RETURN_INITIATED = :ACH_RETURN_INITIATED
              ACH_RETURN_PROCESSED = :ACH_RETURN_PROCESSED
              ACH_RETURN_REJECTED = :ACH_RETURN_REJECTED
              ACH_RETURN_SETTLED = :ACH_RETURN_SETTLED
              AUTHORIZATION = :AUTHORIZATION
              AUTHORIZATION_ADVICE = :AUTHORIZATION_ADVICE
              AUTHORIZATION_EXPIRY = :AUTHORIZATION_EXPIRY
              AUTHORIZATION_REVERSAL = :AUTHORIZATION_REVERSAL
              BALANCE_INQUIRY = :BALANCE_INQUIRY
              BILLING_ERROR = :BILLING_ERROR
              BILLING_ERROR_REVERSAL = :BILLING_ERROR_REVERSAL
              CARD_TO_CARD = :CARD_TO_CARD
              CASH_BACK = :CASH_BACK
              CASH_BACK_REVERSAL = :CASH_BACK_REVERSAL
              CLEARING = :CLEARING
              COLLECTION = :COLLECTION
              CORRECTION_CREDIT = :CORRECTION_CREDIT
              CORRECTION_DEBIT = :CORRECTION_DEBIT
              CREDIT_AUTHORIZATION = :CREDIT_AUTHORIZATION
              CREDIT_AUTHORIZATION_ADVICE = :CREDIT_AUTHORIZATION_ADVICE
              CURRENCY_CONVERSION = :CURRENCY_CONVERSION
              CURRENCY_CONVERSION_REVERSAL = :CURRENCY_CONVERSION_REVERSAL
              DISPUTE_WON = :DISPUTE_WON
              EXTERNAL_ACH_CANCELED = :EXTERNAL_ACH_CANCELED
              EXTERNAL_ACH_INITIATED = :EXTERNAL_ACH_INITIATED
              EXTERNAL_ACH_RELEASED = :EXTERNAL_ACH_RELEASED
              EXTERNAL_ACH_REVERSED = :EXTERNAL_ACH_REVERSED
              EXTERNAL_ACH_SETTLED = :EXTERNAL_ACH_SETTLED
              EXTERNAL_CHECK_CANCELED = :EXTERNAL_CHECK_CANCELED
              EXTERNAL_CHECK_INITIATED = :EXTERNAL_CHECK_INITIATED
              EXTERNAL_CHECK_RELEASED = :EXTERNAL_CHECK_RELEASED
              EXTERNAL_CHECK_REVERSED = :EXTERNAL_CHECK_REVERSED
              EXTERNAL_CHECK_SETTLED = :EXTERNAL_CHECK_SETTLED
              EXTERNAL_FEDNOW_CANCELED = :EXTERNAL_FEDNOW_CANCELED
              EXTERNAL_FEDNOW_INITIATED = :EXTERNAL_FEDNOW_INITIATED
              EXTERNAL_FEDNOW_RELEASED = :EXTERNAL_FEDNOW_RELEASED
              EXTERNAL_FEDNOW_REVERSED = :EXTERNAL_FEDNOW_REVERSED
              EXTERNAL_FEDNOW_SETTLED = :EXTERNAL_FEDNOW_SETTLED
              EXTERNAL_INTEREST_EARNED = :EXTERNAL_INTEREST_EARNED
              EXTERNAL_INTEREST_EARNED_REVERSAL = :EXTERNAL_INTEREST_EARNED_REVERSAL
              EXTERNAL_RTP_CANCELED = :EXTERNAL_RTP_CANCELED
              EXTERNAL_RTP_INITIATED = :EXTERNAL_RTP_INITIATED
              EXTERNAL_RTP_RELEASED = :EXTERNAL_RTP_RELEASED
              EXTERNAL_RTP_REVERSED = :EXTERNAL_RTP_REVERSED
              EXTERNAL_RTP_SETTLED = :EXTERNAL_RTP_SETTLED
              EXTERNAL_STABLECOIN_CANCELED = :EXTERNAL_STABLECOIN_CANCELED
              EXTERNAL_STABLECOIN_INITIATED = :EXTERNAL_STABLECOIN_INITIATED
              EXTERNAL_STABLECOIN_RELEASED = :EXTERNAL_STABLECOIN_RELEASED
              EXTERNAL_STABLECOIN_REVERSED = :EXTERNAL_STABLECOIN_REVERSED
              EXTERNAL_STABLECOIN_SETTLED = :EXTERNAL_STABLECOIN_SETTLED
              EXTERNAL_TRANSFER_CANCELED = :EXTERNAL_TRANSFER_CANCELED
              EXTERNAL_TRANSFER_INITIATED = :EXTERNAL_TRANSFER_INITIATED
              EXTERNAL_TRANSFER_RELEASED = :EXTERNAL_TRANSFER_RELEASED
              EXTERNAL_TRANSFER_REVERSED = :EXTERNAL_TRANSFER_REVERSED
              EXTERNAL_TRANSFER_SETTLED = :EXTERNAL_TRANSFER_SETTLED
              EXTERNAL_WIRE_CANCELED = :EXTERNAL_WIRE_CANCELED
              EXTERNAL_WIRE_INITIATED = :EXTERNAL_WIRE_INITIATED
              EXTERNAL_WIRE_RELEASED = :EXTERNAL_WIRE_RELEASED
              EXTERNAL_WIRE_REVERSED = :EXTERNAL_WIRE_REVERSED
              EXTERNAL_WIRE_SETTLED = :EXTERNAL_WIRE_SETTLED
              FEE = :FEE
              FEE_REVERSAL = :FEE_REVERSAL
              FINANCIAL_AUTHORIZATION = :FINANCIAL_AUTHORIZATION
              FINANCIAL_CREDIT_AUTHORIZATION = :FINANCIAL_CREDIT_AUTHORIZATION
              INSTALLMENT_FEE = :INSTALLMENT_FEE
              INSTALLMENT_FEE_REVERSAL = :INSTALLMENT_FEE_REVERSAL
              INTEREST = :INTEREST
              INTEREST_REVERSAL = :INTEREST_REVERSAL
              INTERNAL_ADJUSTMENT = :INTERNAL_ADJUSTMENT
              INTRA_BANK_CANCELED = :INTRA_BANK_CANCELED
              INTRA_BANK_INITIATED = :INTRA_BANK_INITIATED
              INTRA_BANK_SETTLED = :INTRA_BANK_SETTLED
              LATE_PAYMENT = :LATE_PAYMENT
              LATE_PAYMENT_REVERSAL = :LATE_PAYMENT_REVERSAL
              LOSS_WRITE_OFF = :LOSS_WRITE_OFF
              PROVISIONAL_CREDIT = :PROVISIONAL_CREDIT
              PROVISIONAL_CREDIT_REVERSAL = :PROVISIONAL_CREDIT_REVERSAL
              SERVICE = :SERVICE
              RETURN = :RETURN
              RETURN_REVERSAL = :RETURN_REVERSAL
              TRANSFER = :TRANSFER
              TRANSFER_INSUFFICIENT_FUNDS = :TRANSFER_INSUFFICIENT_FUNDS
              RETURNED_PAYMENT = :RETURNED_PAYMENT
              RETURNED_PAYMENT_REVERSAL = :RETURNED_PAYMENT_REVERSAL
              LITHIC_NETWORK_PAYMENT = :LITHIC_NETWORK_PAYMENT
              LITHIC_PROGRAM_TRANSFER = :LITHIC_PROGRAM_TRANSFER
              BANK_PROGRAM_TRANSFER = :BANK_PROGRAM_TRANSFER
              ANNUAL = :ANNUAL
              ANNUAL_REVERSAL = :ANNUAL_REVERSAL
              QUARTERLY = :QUARTERLY
              QUARTERLY_REVERSAL = :QUARTERLY_REVERSAL
              MONTHLY = :MONTHLY
              MONTHLY_REVERSAL = :MONTHLY_REVERSAL
              ACCOUNT_TO_ACCOUNT = :ACCOUNT_TO_ACCOUNT
              STABLECOIN_RECEIVED = :STABLECOIN_RECEIVED
              STABLECOIN_INITIATED = :STABLECOIN_INITIATED
              STABLECOIN_REVIEWED = :STABLECOIN_REVIEWED
              STABLECOIN_SENT = :STABLECOIN_SENT
              STABLECOIN_SETTLED = :STABLECOIN_SETTLED
              STABLECOIN_REJECTED = :STABLECOIN_REJECTED
              INSTANCE_TO_INSTANCE = :INSTANCE_TO_INSTANCE

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end
        end
      end

      StatementLineItems = Statements::StatementLineItems
    end
  end
end
