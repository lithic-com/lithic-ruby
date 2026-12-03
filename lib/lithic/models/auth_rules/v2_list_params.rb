# frozen_string_literal: true

module Lithic
  module Models
    module AuthRules
      # @see Lithic::Resources::AuthRules::V2#list
      class V2ListParams < Lithic::Internal::Type::BaseModel
        extend Lithic::Internal::Type::RequestParameters::Converter
        include Lithic::Internal::Type::RequestParameters

        # @!attribute account_token
        #   Only return Auth Rules that are bound to the provided account token.
        #
        #   @return [String, nil]
        optional :account_token, String

        # @!attribute business_account_token
        #   Only return Auth Rules that are bound to the provided business account token.
        #
        #   @return [String, nil]
        optional :business_account_token, String

        # @!attribute card_tags
        #   Only return Auth Rules that would apply to a card carrying all of these tags,
        #   e.g. `card_tags[segment]=gold&card_tags[region]=eu`. Returns rules bound to any
        #   of the tags and leaves out rules that exclude one of them. Each key may be given
        #   once, with up to 10 keys. Cannot be combined with `card_token`, `account_token`
        #   or `business_account_token`.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :card_tags, Lithic::Internal::Type::HashOf[String]

        # @!attribute card_token
        #   Only return Auth Rules that are bound to the provided card token.
        #
        #   @return [String, nil]
        optional :card_token, String

        # @!attribute ending_before
        #   A cursor representing an item's token before which a page of results should end.
        #   Used to retrieve the previous page of results before this item.
        #
        #   @return [String, nil]
        optional :ending_before, String

        # @!attribute event_stream
        #   Deprecated: Use event_streams instead. Only return Auth rules that are executed
        #   during the provided event stream.
        #
        #   @return [Symbol, Lithic::Models::AuthRules::EventStream, nil]
        optional :event_stream, enum: -> { Lithic::AuthRules::EventStream }

        # @!attribute event_streams
        #   Only return Auth rules that are executed during any of the provided event
        #   streams. If event_streams and event_stream are specified, the values will be
        #   combined.
        #
        #   @return [Array<Symbol, Lithic::Models::AuthRules::EventStream>, nil]
        optional :event_streams, -> { Lithic::Internal::Type::ArrayOf[enum: Lithic::AuthRules::EventStream] }

        # @!attribute page_size
        #   Page size (for pagination).
        #
        #   @return [Integer, nil]
        optional :page_size, Integer

        # @!attribute scope
        #   Only return Auth Rules that are bound to the provided scope. When no token is
        #   provided, `CARD` also returns Auth Rules that include a `CARD_TAG` entity.
        #
        #   @return [Symbol, Lithic::Models::AuthRules::V2ListParams::Scope, nil]
        optional :scope, enum: -> { Lithic::AuthRules::V2ListParams::Scope }

        # @!attribute starting_after
        #   A cursor representing an item's token after which a page of results should
        #   begin. Used to retrieve the next page of results after this item.
        #
        #   @return [String, nil]
        optional :starting_after, String

        # @!method initialize(account_token: nil, business_account_token: nil, card_tags: nil, card_token: nil, ending_before: nil, event_stream: nil, event_streams: nil, page_size: nil, scope: nil, starting_after: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Lithic::Models::AuthRules::V2ListParams} for more details.
        #
        #   @param account_token [String] Only return Auth Rules that are bound to the provided account token.
        #
        #   @param business_account_token [String] Only return Auth Rules that are bound to the provided business account token.
        #
        #   @param card_tags [Hash{Symbol=>String}] Only return Auth Rules that would apply to a card carrying all of these tags, e.
        #
        #   @param card_token [String] Only return Auth Rules that are bound to the provided card token.
        #
        #   @param ending_before [String] A cursor representing an item's token before which a page of results should end.
        #
        #   @param event_stream [Symbol, Lithic::Models::AuthRules::EventStream] Deprecated: Use event_streams instead. Only return Auth rules that are executed
        #
        #   @param event_streams [Array<Symbol, Lithic::Models::AuthRules::EventStream>] Only return Auth rules that are executed during any of the provided event stream
        #
        #   @param page_size [Integer] Page size (for pagination).
        #
        #   @param scope [Symbol, Lithic::Models::AuthRules::V2ListParams::Scope] Only return Auth Rules that are bound to the provided scope. When no token is pr
        #
        #   @param starting_after [String] A cursor representing an item's token after which a page of results should begin
        #
        #   @param request_options [Lithic::RequestOptions, Hash{Symbol=>Object}]

        # Only return Auth Rules that are bound to the provided scope. When no token is
        # provided, `CARD` also returns Auth Rules that include a `CARD_TAG` entity.
        module Scope
          extend Lithic::Internal::Type::Enum

          PROGRAM = :PROGRAM
          ACCOUNT = :ACCOUNT
          BUSINESS_ACCOUNT = :BUSINESS_ACCOUNT
          CARD = :CARD
          ANY = :ANY

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
