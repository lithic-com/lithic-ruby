# frozen_string_literal: true

module Lithic
  module Models
    # @see Lithic::Resources::Cards#retrieve_with_pan
    class CardRetrieveWithPanParams < Lithic::Internal::Type::BaseModel
      extend Lithic::Internal::Type::RequestParameters::Converter
      include Lithic::Internal::Type::RequestParameters

      # @!attribute card_token
      #
      #   @return [String]
      required :card_token, String

      # @!attribute include
      #   Additional data to include in the response. Pass `cvv` to also return the card's
      #   CVV.
      #
      #   @return [Array<Symbol, Lithic::Models::CardRetrieveWithPanParams::Include>, nil]
      optional :include,
               -> { Lithic::Internal::Type::ArrayOf[enum: Lithic::CardRetrieveWithPanParams::Include] }

      # @!method initialize(card_token:, include: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Lithic::Models::CardRetrieveWithPanParams} for more details.
      #
      #   @param card_token [String]
      #
      #   @param include [Array<Symbol, Lithic::Models::CardRetrieveWithPanParams::Include>] Additional data to include in the response. Pass `cvv` to also return the card's
      #
      #   @param request_options [Lithic::RequestOptions, Hash{Symbol=>Object}]

      module Include
        extend Lithic::Internal::Type::Enum

        CVV = :cvv

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
