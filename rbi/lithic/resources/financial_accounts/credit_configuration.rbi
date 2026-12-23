# typed: strong

module Lithic
  module Resources
    class FinancialAccounts
      class CreditConfiguration
        # Get an Account's credit configuration
        sig do
          params(
            financial_account_token: String,
            request_options: Lithic::RequestOptions::OrHash
          ).returns(Lithic::FinancialAccounts::FinancialAccountCreditConfig)
        end
        def retrieve(
          # Globally unique identifier for financial account.
          financial_account_token,
          request_options: {}
        )
        end

        # Update an account's credit configuration. A credit product can only be assigned
        # while the financial account is in the `PENDING` state, and it can't be changed
        # once assigned. For charge card programs, assigning a credit product transitions
        # the account to `OPEN`. For revolving credit programs, the account transitions to
        # `OPEN` once it has a credit product, a credit limit, and an interest tier
        # schedule entry in effect
        sig do
          params(
            financial_account_token: String,
            auto_collection_configuration:
              Lithic::FinancialAccounts::CreditConfigurationUpdateParams::AutoCollectionConfiguration::OrHash,
            credit_limit: Integer,
            credit_product_token: String,
            external_bank_account_token: String,
            tier: String,
            request_options: Lithic::RequestOptions::OrHash
          ).returns(Lithic::FinancialAccounts::FinancialAccountCreditConfig)
        end
        def update(
          # Globally unique identifier for financial account.
          financial_account_token,
          auto_collection_configuration: nil,
          credit_limit: nil,
          # Globally unique identifier for the credit product. This can only be set while
          # the financial account is in the `PENDING` state. Because assigning a credit
          # product transitions the account to `OPEN`, a credit product can be attached only
          # once; updating it on an account in any other state returns a `403`
          credit_product_token: nil,
          external_bank_account_token: nil,
          # Tier to assign to a financial account
          tier: nil,
          request_options: {}
        )
        end

        # @api private
        sig { params(client: Lithic::Client).returns(T.attached_class) }
        def self.new(client:)
        end
      end
    end
  end
end
