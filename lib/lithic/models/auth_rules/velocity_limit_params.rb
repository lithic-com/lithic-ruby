# frozen_string_literal: true

module Lithic
  module Models
    module AuthRules
      class VelocityLimitParams < Lithic::Internal::Type::BaseModel
        # @!attribute period
        #   Velocity over the current day since 00:00 / 12 AM in Eastern Time
        #
        #   @return [Lithic::Models::AuthRules::VelocityLimitPeriod::TrailingWindowObject, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowDay, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowWeek, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowMonth, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowYear]
        required :period, union: -> { Lithic::AuthRules::VelocityLimitPeriod }

        # @!attribute scope
        #   The scope the velocity is calculated for
        #
        #   `PROGRAM` counts every transaction in the program. Velocity limit rules accept
        #   it only on the ASA_FALLBACK_AUTHORIZATION event stream, with a period of at most
        #   one day.
        #
        #   @return [Symbol, Lithic::Models::AuthRules::VelocityLimitParams::Scope]
        required :scope, enum: -> { Lithic::AuthRules::VelocityLimitParams::Scope }

        # @!attribute filters
        #   Tags are set after a transaction is decided, so `include_tags` and
        #   `exclude_tags` don't filter the transaction being evaluated.
        #
        #   @return [Lithic::Models::AuthRules::VelocityLimitFilters, nil]
        optional :filters, -> { Lithic::AuthRules::VelocityLimitFilters }

        # @!attribute limit_amount
        #   The maximum amount of spend velocity allowed in the period in minor units (the
        #   smallest unit of a currency, e.g. cents for USD). Transactions exceeding this
        #   limit will be declined.
        #
        #   @return [Integer, nil]
        optional :limit_amount, Integer, nil?: true

        # @!attribute limit_cash_amount
        #   The maximum amount of cash spend velocity allowed in the period in minor units
        #   (the smallest unit of a currency, e.g. cents for USD). Cash spend covers ATM
        #   withdrawals, cash disbursements, and purchases with cashback. Transactions
        #   exceeding this limit will be declined.
        #
        #   @return [Integer, nil]
        optional :limit_cash_amount, Integer, nil?: true

        # @!attribute limit_cash_count
        #   The number of cash spend velocity impacting transactions may not exceed this
        #   limit in the period. Transactions exceeding this limit will be declined. A cash
        #   velocity impacting transaction is an ATM withdrawal, cash disbursement, or
        #   purchase with cashback that has been authorized, and optionally settled, or a
        #   force post (a transaction that settled without prior authorization).
        #
        #   @return [Integer, nil]
        optional :limit_cash_count, Integer, nil?: true

        # @!attribute limit_count
        #   The number of spend velocity impacting transactions may not exceed this limit in
        #   the period. Transactions exceeding this limit will be declined. A spend velocity
        #   impacting transaction is a transaction that has been authorized, and optionally
        #   settled, or a force post (a transaction that settled without prior
        #   authorization).
        #
        #   @return [Integer, nil]
        optional :limit_count, Integer, nil?: true

        # @!method initialize(period:, scope:, filters: nil, limit_amount: nil, limit_cash_amount: nil, limit_cash_count: nil, limit_count: nil)
        #   Some parameter documentations has been truncated, see
        #   {Lithic::Models::AuthRules::VelocityLimitParams} for more details.
        #
        #   @param period [Lithic::Models::AuthRules::VelocityLimitPeriod::TrailingWindowObject, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowDay, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowWeek, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowMonth, Lithic::Models::AuthRules::VelocityLimitPeriod::FixedWindowYear] Velocity over the current day since 00:00 / 12 AM in Eastern Time
        #
        #   @param scope [Symbol, Lithic::Models::AuthRules::VelocityLimitParams::Scope] The scope the velocity is calculated for
        #
        #   @param filters [Lithic::Models::AuthRules::VelocityLimitFilters] Tags are set after a transaction is decided, so `include_tags` and `exclude_tags
        #
        #   @param limit_amount [Integer, nil] The maximum amount of spend velocity allowed in the period in minor units (the s
        #
        #   @param limit_cash_amount [Integer, nil] The maximum amount of cash spend velocity allowed in the period in minor units (
        #
        #   @param limit_cash_count [Integer, nil] The number of cash spend velocity impacting transactions may not exceed this lim
        #
        #   @param limit_count [Integer, nil] The number of spend velocity impacting transactions may not exceed this limit in

        # The scope the velocity is calculated for
        #
        # `PROGRAM` counts every transaction in the program. Velocity limit rules accept
        # it only on the ASA_FALLBACK_AUTHORIZATION event stream, with a period of at most
        # one day.
        #
        # @see Lithic::Models::AuthRules::VelocityLimitParams#scope
        module Scope
          extend Lithic::Internal::Type::Enum

          CARD = :CARD
          ACCOUNT = :ACCOUNT
          PROGRAM = :PROGRAM

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
