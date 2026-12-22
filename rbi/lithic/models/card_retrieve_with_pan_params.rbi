# typed: strong

module Lithic
  module Models
    class CardRetrieveWithPanParams < Lithic::Internal::Type::BaseModel
      extend Lithic::Internal::Type::RequestParameters::Converter
      include Lithic::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Lithic::CardRetrieveWithPanParams, Lithic::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :card_token

      # Additional data to include in the response. Pass `cvv` to also return the card's
      # CVV.
      sig do
        returns(
          T.nilable(
            T::Array[Lithic::CardRetrieveWithPanParams::Include::OrSymbol]
          )
        )
      end
      attr_reader :include

      sig do
        params(
          include:
            T::Array[Lithic::CardRetrieveWithPanParams::Include::OrSymbol]
        ).void
      end
      attr_writer :include

      sig do
        params(
          card_token: String,
          include:
            T::Array[Lithic::CardRetrieveWithPanParams::Include::OrSymbol],
          request_options: Lithic::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        card_token:,
        # Additional data to include in the response. Pass `cvv` to also return the card's
        # CVV.
        include: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            card_token: String,
            include:
              T::Array[Lithic::CardRetrieveWithPanParams::Include::OrSymbol],
            request_options: Lithic::RequestOptions
          }
        )
      end
      def to_hash
      end

      module Include
        extend Lithic::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, Lithic::CardRetrieveWithPanParams::Include)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CVV =
          T.let(:cvv, Lithic::CardRetrieveWithPanParams::Include::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Lithic::CardRetrieveWithPanParams::Include::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
