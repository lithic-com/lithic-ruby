# frozen_string_literal: true

module Lithic
  module Models
    # @see Lithic::Resources::Cards#create_with_pan
    class CardCreateWithPanParams < Lithic::Internal::Type::BaseModel
      extend Lithic::Internal::Type::RequestParameters::Converter
      include Lithic::Internal::Type::RequestParameters

      # @!attribute type
      #   Card types:
      #
      #   - `VIRTUAL` - Card will authorize at any merchant and can be added to a digital
      #     wallet like Apple Pay or Google Pay (if the card program is digital
      #     wallet-enabled).
      #   - `PHYSICAL` - Manufactured and sent to the cardholder. We offer white label
      #     branding, credit, ATM, PIN debit, chip/EMV, NFC and magstripe functionality.
      #     Reach out at [lithic.com/contact](https://lithic.com/contact) for more
      #     information.
      #   - `SINGLE_USE` - Card is closed upon first successful authorization.
      #   - `MERCHANT_LOCKED` - Card is locked to the first merchant that successfully
      #     authorizes the card.
      #   - `UNLOCKED` - _[Deprecated]_ Similar behavior to VIRTUAL cards, please use
      #     VIRTUAL instead.
      #   - `DIGITAL_WALLET` - _[Deprecated]_ Similar behavior to VIRTUAL cards, please
      #     use VIRTUAL instead.
      #
      #   @return [Symbol, Lithic::Models::CardCreateWithPanParams::Type]
      required :type, enum: -> { Lithic::CardCreateWithPanParams::Type }

      # @!attribute include
      #   Additional data to include in the response. Pass `cvv` to also return the card's
      #   CVV.
      #
      #   @return [Array<Symbol, Lithic::Models::CardCreateWithPanParams::Include>, nil]
      optional :include, -> { Lithic::Internal::Type::ArrayOf[enum: Lithic::CardCreateWithPanParams::Include] }

      # @!attribute account_token
      #   Globally unique identifier for the account that the card will be associated
      #   with. Required for programs enrolling users using the
      #   [/account_holders endpoint](https://docs.lithic.com/docs/account-holders-kyc).
      #   See [Managing Your Program](doc:managing-your-program) for more information.
      #
      #   @return [String, nil]
      optional :account_token, String

      # @!attribute bulk_order_token
      #   Globally unique identifier for an existing bulk order to associate this card
      #   with. When specified, the card will be added to the bulk order for batch
      #   shipment. Only applicable to cards of type PHYSICAL
      #
      #   @return [String, nil]
      optional :bulk_order_token, String

      # @!attribute card_program_token
      #   For card programs with more than one BIN range. This must be configured with
      #   Lithic before use. Identifies the card program/BIN range under which to create
      #   the card. If omitted, will utilize the program's default `card_program_token`.
      #   In Sandbox, use 00000000-0000-0000-1000-000000000000 and
      #   00000000-0000-0000-2000-000000000000 to test creating cards on specific card
      #   programs.
      #
      #   @return [String, nil]
      optional :card_program_token, String

      # @!attribute carrier
      #
      #   @return [Lithic::Models::Carrier, nil]
      optional :carrier, -> { Lithic::Carrier }

      # @!attribute digital_card_art_token
      #   Specifies the digital card art to be displayed in the user’s digital wallet
      #   after tokenization. This artwork must be approved by Mastercard and configured
      #   by Lithic to use. See
      #   [Flexible Card Art Guide](https://docs.lithic.com/docs/about-digital-wallets#flexible-card-art).
      #
      #   @return [String, nil]
      optional :digital_card_art_token, String

      # @!attribute exp_month
      #   Two digit (MM) expiry month. If neither `exp_month` nor `exp_year` is provided,
      #   an expiration date five years in the future will be generated. Five years is the
      #   maximum expiration date. Cards expire at the end of this month in UTC. A card
      #   with expiry month 01 can be used through 23:59:59 UTC on January 31 and is
      #   declined from 00:00:00 UTC on February 1.
      #
      #   @return [String, nil]
      optional :exp_month, String

      # @!attribute exp_year
      #   Four digit (yyyy) expiry year. If neither `exp_month` nor `exp_year` is
      #   provided, an expiration date five years in the future will be generated. Five
      #   years is the maximum expiration date.
      #
      #   @return [String, nil]
      optional :exp_year, String

      # @!attribute memo
      #   Friendly name to identify the card.
      #
      #   @return [String, nil]
      optional :memo, String

      # @!attribute pin
      #   Encrypted PIN block (in base64). Applies to cards of type `PHYSICAL` and
      #   `VIRTUAL`. See
      #   [Encrypted PIN Block](https://docs.lithic.com/docs/cards#encrypted-pin-block).
      #
      #   @return [String, nil]
      optional :pin, String

      # @!attribute product_id
      #   Only applicable to cards of type `PHYSICAL`. This must be configured with Lithic
      #   before use. Specifies the configuration (i.e., physical card art) that the card
      #   should be manufactured with.
      #
      #   @return [String, nil]
      optional :product_id, String

      # @!attribute replacement_account_token
      #   Restricted field limited to select use cases. Lithic will reach out directly if
      #   this field should be used. Globally unique identifier for the replacement card's
      #   account. If this field is specified, `replacement_for` must also be specified.
      #   If `replacement_for` is specified and this field is omitted, the replacement
      #   card's account will be inferred from the card being replaced.
      #
      #   @return [String, nil]
      optional :replacement_account_token, String

      # @!attribute replacement_comment
      #   Additional context or information related to the card that this card will
      #   replace.
      #
      #   @return [String, nil]
      optional :replacement_comment, String

      # @!attribute replacement_for
      #   Globally unique identifier for the card that this card will replace. If the card
      #   type is `PHYSICAL` it will be replaced by a `PHYSICAL` card. If the card type is
      #   `VIRTUAL` it will be replaced by a `VIRTUAL` card.
      #
      #   @return [String, nil]
      optional :replacement_for, String

      # @!attribute replacement_substatus
      #   Card state substatus values for the card that this card will replace:
      #
      #   - `LOST` - The physical card is no longer in the cardholder's possession due to
      #     being lost or never received by the cardholder.
      #   - `COMPROMISED` - Card information has been exposed, potentially leading to
      #     unauthorized access. This may involve physical card theft, cloning, or online
      #     data breaches.
      #   - `DAMAGED` - The physical card is not functioning properly, such as having chip
      #     failures or a demagnetized magnetic stripe.
      #   - `END_USER_REQUEST` - The cardholder requested the closure of the card for
      #     reasons unrelated to fraud or damage, such as switching to a different product
      #     or closing the account.
      #   - `ISSUER_REQUEST` - The issuer closed the card for reasons unrelated to fraud
      #     or damage, such as account inactivity, product or policy changes, or
      #     technology upgrades.
      #   - `NOT_ACTIVE` - The card hasn’t had any transaction activity for a specified
      #     period, applicable to statuses like `PAUSED` or `CLOSED`.
      #   - `SUSPICIOUS_ACTIVITY` - The card has one or more suspicious transactions or
      #     activities that require review. This can involve prompting the cardholder to
      #     confirm legitimate use or report confirmed fraud.
      #   - `INTERNAL_REVIEW` - The card is temporarily paused pending further internal
      #     review.
      #   - `EXPIRED` - The card has expired and has been closed without being reissued.
      #   - `UNDELIVERABLE` - The card cannot be delivered to the cardholder and has been
      #     returned.
      #   - `OTHER` - The reason for the status does not fall into any of the above
      #     categories. A comment should be provided to specify the reason.
      #
      #   @return [Symbol, Lithic::Models::CardCreateWithPanParams::ReplacementSubstatus, nil]
      optional :replacement_substatus, enum: -> { Lithic::CardCreateWithPanParams::ReplacementSubstatus }

      # @!attribute shipping_address
      #
      #   @return [Lithic::Models::ShippingAddress, nil]
      optional :shipping_address, -> { Lithic::ShippingAddress }

      # @!attribute shipping_method
      #   Shipping method for the card. Only applies to cards of type PHYSICAL. Use of
      #   options besides `STANDARD` require additional permissions.
      #
      #   - `STANDARD` - USPS regular mail or similar international option, with no
      #     tracking
      #   - `STANDARD_WITH_TRACKING` - USPS regular mail or similar international option,
      #     with tracking
      #   - `PRIORITY` - USPS Priority, 1-3 day shipping, with tracking
      #   - `EXPRESS` - FedEx or UPS depending on card manufacturer, Express, 3-day
      #     shipping, with tracking
      #   - `2_DAY` - FedEx or UPS depending on card manufacturer, 2-day shipping, with
      #     tracking
      #   - `EXPEDITED` - FedEx or UPS depending on card manufacturer, Standard Overnight
      #     or similar international option, with tracking
      #   - `BULK` - Card will be shipped as part of a bulk fulfillment order. The
      #     shipping method and timeline are inherited from the parent bulk order.
      #
      #   @return [Symbol, Lithic::Models::CardCreateWithPanParams::ShippingMethod, nil]
      optional :shipping_method, enum: -> { Lithic::CardCreateWithPanParams::ShippingMethod }

      # @!attribute spend_limit
      #   Amount (in cents) to limit approved authorizations (e.g. 100000 would be a
      #   $1,000 limit). Transaction requests above the spend limit will be declined. Note
      #   that a spend limit of 0 is effectively no limit, and should only be used to
      #   reset or remove a prior limit. Only a limit of 1 or above will result in
      #   declined transactions due to checks against the card limit.
      #
      #   @return [Integer, nil]
      optional :spend_limit, Integer

      # @!attribute spend_limit_duration
      #   Spend limit duration values:
      #
      #   - `ANNUALLY` - Card will authorize transactions up to spend limit for the
      #     trailing year.
      #   - `FOREVER` - Card will authorize only up to spend limit for the entire lifetime
      #     of the card.
      #   - `MONTHLY` - Card will authorize transactions up to spend limit for the
      #     trailing month. To support recurring monthly payments, which can occur on
      #     different day every month, the time window we consider for monthly velocity
      #     starts 6 days after the current calendar date one month prior.
      #   - `TRANSACTION` - Card will authorize multiple transactions if each individual
      #     transaction is under the spend limit.
      #
      #   @return [Symbol, Lithic::Models::SpendLimitDuration, nil]
      optional :spend_limit_duration, enum: -> { Lithic::SpendLimitDuration }

      # @!attribute state
      #   Card state values:
      #
      #   - `OPEN` - Card will approve authorizations (if they match card and account
      #     parameters).
      #   - `PAUSED` - Card will decline authorizations, but can be resumed at a later
      #     time.
      #
      #   @return [Symbol, Lithic::Models::CardCreateWithPanParams::State, nil]
      optional :state, enum: -> { Lithic::CardCreateWithPanParams::State }

      # @!attribute tags
      #   Key-value pairs to tag the card with. A replacement card does not inherit tags
      #   from the card it replaces. A card can have at most 50 tags, with keys up to 40
      #   characters and values up to 500 characters
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :tags, Lithic::Internal::Type::HashOf[String]

      # @!method initialize(type:, include: nil, account_token: nil, bulk_order_token: nil, card_program_token: nil, carrier: nil, digital_card_art_token: nil, exp_month: nil, exp_year: nil, memo: nil, pin: nil, product_id: nil, replacement_account_token: nil, replacement_comment: nil, replacement_for: nil, replacement_substatus: nil, shipping_address: nil, shipping_method: nil, spend_limit: nil, spend_limit_duration: nil, state: nil, tags: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Lithic::Models::CardCreateWithPanParams} for more details.
      #
      #   @param type [Symbol, Lithic::Models::CardCreateWithPanParams::Type] Card types:
      #
      #   @param include [Array<Symbol, Lithic::Models::CardCreateWithPanParams::Include>] Additional data to include in the response. Pass `cvv` to also return the card's
      #
      #   @param account_token [String] Globally unique identifier for the account that the card will be associated with
      #
      #   @param bulk_order_token [String] Globally unique identifier for an existing bulk order to associate this card wit
      #
      #   @param card_program_token [String] For card programs with more than one BIN range. This must be configured with Lit
      #
      #   @param carrier [Lithic::Models::Carrier]
      #
      #   @param digital_card_art_token [String] Specifies the digital card art to be displayed in the user’s digital wallet afte
      #
      #   @param exp_month [String] Two digit (MM) expiry month. If neither `exp_month` nor `exp_year` is provided,
      #
      #   @param exp_year [String] Four digit (yyyy) expiry year. If neither `exp_month` nor `exp_year` is provided
      #
      #   @param memo [String] Friendly name to identify the card.
      #
      #   @param pin [String] Encrypted PIN block (in base64). Applies to cards of type `PHYSICAL` and `VIRTUA
      #
      #   @param product_id [String] Only applicable to cards of type `PHYSICAL`. This must be configured with Lithic
      #
      #   @param replacement_account_token [String] Restricted field limited to select use cases. Lithic will reach out directly if
      #
      #   @param replacement_comment [String] Additional context or information related to the card that this card will replac
      #
      #   @param replacement_for [String] Globally unique identifier for the card that this card will replace. If the card
      #
      #   @param replacement_substatus [Symbol, Lithic::Models::CardCreateWithPanParams::ReplacementSubstatus] Card state substatus values for the card that this card will replace:
      #
      #   @param shipping_address [Lithic::Models::ShippingAddress]
      #
      #   @param shipping_method [Symbol, Lithic::Models::CardCreateWithPanParams::ShippingMethod] Shipping method for the card. Only applies to cards of type PHYSICAL.
      #
      #   @param spend_limit [Integer] Amount (in cents) to limit approved authorizations (e.g. 100000 would be a $1,00
      #
      #   @param spend_limit_duration [Symbol, Lithic::Models::SpendLimitDuration] Spend limit duration values:
      #
      #   @param state [Symbol, Lithic::Models::CardCreateWithPanParams::State] Card state values:
      #
      #   @param tags [Hash{Symbol=>String}] Key-value pairs to tag the card with. A replacement card does not inherit tags f
      #
      #   @param request_options [Lithic::RequestOptions, Hash{Symbol=>Object}]

      # Card types:
      #
      # - `VIRTUAL` - Card will authorize at any merchant and can be added to a digital
      #   wallet like Apple Pay or Google Pay (if the card program is digital
      #   wallet-enabled).
      # - `PHYSICAL` - Manufactured and sent to the cardholder. We offer white label
      #   branding, credit, ATM, PIN debit, chip/EMV, NFC and magstripe functionality.
      #   Reach out at [lithic.com/contact](https://lithic.com/contact) for more
      #   information.
      # - `SINGLE_USE` - Card is closed upon first successful authorization.
      # - `MERCHANT_LOCKED` - Card is locked to the first merchant that successfully
      #   authorizes the card.
      # - `UNLOCKED` - _[Deprecated]_ Similar behavior to VIRTUAL cards, please use
      #   VIRTUAL instead.
      # - `DIGITAL_WALLET` - _[Deprecated]_ Similar behavior to VIRTUAL cards, please
      #   use VIRTUAL instead.
      module Type
        extend Lithic::Internal::Type::Enum

        MERCHANT_LOCKED = :MERCHANT_LOCKED
        PHYSICAL = :PHYSICAL
        SINGLE_USE = :SINGLE_USE
        VIRTUAL = :VIRTUAL
        UNLOCKED = :UNLOCKED
        DIGITAL_WALLET = :DIGITAL_WALLET

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      module Include
        extend Lithic::Internal::Type::Enum

        CVV = :cvv

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Card state substatus values for the card that this card will replace:
      #
      # - `LOST` - The physical card is no longer in the cardholder's possession due to
      #   being lost or never received by the cardholder.
      # - `COMPROMISED` - Card information has been exposed, potentially leading to
      #   unauthorized access. This may involve physical card theft, cloning, or online
      #   data breaches.
      # - `DAMAGED` - The physical card is not functioning properly, such as having chip
      #   failures or a demagnetized magnetic stripe.
      # - `END_USER_REQUEST` - The cardholder requested the closure of the card for
      #   reasons unrelated to fraud or damage, such as switching to a different product
      #   or closing the account.
      # - `ISSUER_REQUEST` - The issuer closed the card for reasons unrelated to fraud
      #   or damage, such as account inactivity, product or policy changes, or
      #   technology upgrades.
      # - `NOT_ACTIVE` - The card hasn’t had any transaction activity for a specified
      #   period, applicable to statuses like `PAUSED` or `CLOSED`.
      # - `SUSPICIOUS_ACTIVITY` - The card has one or more suspicious transactions or
      #   activities that require review. This can involve prompting the cardholder to
      #   confirm legitimate use or report confirmed fraud.
      # - `INTERNAL_REVIEW` - The card is temporarily paused pending further internal
      #   review.
      # - `EXPIRED` - The card has expired and has been closed without being reissued.
      # - `UNDELIVERABLE` - The card cannot be delivered to the cardholder and has been
      #   returned.
      # - `OTHER` - The reason for the status does not fall into any of the above
      #   categories. A comment should be provided to specify the reason.
      module ReplacementSubstatus
        extend Lithic::Internal::Type::Enum

        LOST = :LOST
        COMPROMISED = :COMPROMISED
        DAMAGED = :DAMAGED
        END_USER_REQUEST = :END_USER_REQUEST
        ISSUER_REQUEST = :ISSUER_REQUEST
        NOT_ACTIVE = :NOT_ACTIVE
        SUSPICIOUS_ACTIVITY = :SUSPICIOUS_ACTIVITY
        INTERNAL_REVIEW = :INTERNAL_REVIEW
        EXPIRED = :EXPIRED
        UNDELIVERABLE = :UNDELIVERABLE
        OTHER = :OTHER

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Shipping method for the card. Only applies to cards of type PHYSICAL. Use of
      # options besides `STANDARD` require additional permissions.
      #
      # - `STANDARD` - USPS regular mail or similar international option, with no
      #   tracking
      # - `STANDARD_WITH_TRACKING` - USPS regular mail or similar international option,
      #   with tracking
      # - `PRIORITY` - USPS Priority, 1-3 day shipping, with tracking
      # - `EXPRESS` - FedEx or UPS depending on card manufacturer, Express, 3-day
      #   shipping, with tracking
      # - `2_DAY` - FedEx or UPS depending on card manufacturer, 2-day shipping, with
      #   tracking
      # - `EXPEDITED` - FedEx or UPS depending on card manufacturer, Standard Overnight
      #   or similar international option, with tracking
      # - `BULK` - Card will be shipped as part of a bulk fulfillment order. The
      #   shipping method and timeline are inherited from the parent bulk order.
      module ShippingMethod
        extend Lithic::Internal::Type::Enum

        SHIPPING_METHOD_2_DAY = :"2_DAY"
        BULK = :BULK
        EXPEDITED = :EXPEDITED
        EXPRESS = :EXPRESS
        PRIORITY = :PRIORITY
        STANDARD = :STANDARD
        STANDARD_WITH_TRACKING = :STANDARD_WITH_TRACKING

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Card state values:
      #
      # - `OPEN` - Card will approve authorizations (if they match card and account
      #   parameters).
      # - `PAUSED` - Card will decline authorizations, but can be resumed at a later
      #   time.
      module State
        extend Lithic::Internal::Type::Enum

        OPEN = :OPEN
        PAUSED = :PAUSED

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
