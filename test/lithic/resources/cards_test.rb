# frozen_string_literal: true

require_relative "../test_helper"

class Lithic::Test::Resources::CardsTest < Lithic::Test::ResourceTest
  def test_create_required_params
    response = @lithic.cards.create(type: :VIRTUAL)

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_retrieve
    response = @lithic.cards.retrieve("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_update
    response = @lithic.cards.update("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_list
    response = @lithic.cards.list

    assert_pattern do
      response => Lithic::Internal::CursorPage
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Lithic::NonPCICard
    end

    assert_pattern do
      row => {
        token: String,
        account_token: String,
        card_program_token: String,
        created: Time,
        funding: Lithic::NonPCICard::Funding | nil,
        last_four: String,
        pin_status: Lithic::NonPCICard::PinStatus,
        spend_limit: Integer,
        spend_limit_duration: Lithic::SpendLimitDuration,
        state: Lithic::NonPCICard::State,
        tags: ^(Lithic::Internal::Type::HashOf[String]),
        type: Lithic::NonPCICard::Type,
        auth_rule_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        bulk_order_token: String | nil,
        cardholder_currency: String | nil,
        comment: String | nil,
        digital_card_art_token: String | nil,
        exp_month: String | nil,
        exp_year: String | nil,
        hostname: String | nil,
        memo: String | nil,
        network_program_token: String | nil,
        pending_commands: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        product_id: String | nil,
        replacement_for: String | nil,
        substatus: Lithic::NonPCICard::Substatus | nil
      }
    end
  end

  def test_convert_physical_required_params
    response =
      @lithic.cards.convert_physical(
        "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e",
        shipping_address: {
          address1: "5 Broad Street",
          city: "NEW YORK",
          country: "USA",
          first_name: "Janet",
          last_name: "Yellen",
          postal_code: "10001",
          state: "NY"
        }
      )

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_create_with_pan_required_params
    response = @lithic.cards.create_with_pan(type: :MERCHANT_LOCKED)

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_embed_required_params
    response = @lithic.cards.embed(embed_request: "embed_request", hmac: "hmac")

    assert_pattern do
      response => String
    end
  end

  def test_provision
    response = @lithic.cards.provision("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Models::CardProvisionResponse
    end

    assert_pattern do
      response => {
        provisioning_payload: Lithic::Models::CardProvisionResponse::ProvisioningPayload | nil
      }
    end
  end

  def test_reassign_account_required_params
    response =
      @lithic.cards.reassign_account(
        "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e",
        new_account_token: "82d7c408-2bbb-4f63-889a-8a2a2b1601af"
      )

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_reissue
    response = @lithic.cards.reissue("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_renew_required_params
    response =
      @lithic.cards.renew(
        "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e",
        shipping_address: {
          address1: "5 Broad Street",
          city: "NEW YORK",
          country: "USA",
          first_name: "Janet",
          last_name: "Yellen",
          postal_code: "10001",
          state: "NY"
        }
      )

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_retrieve_signals
    response = @lithic.cards.retrieve_signals("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::SignalsResponse
    end

    assert_pattern do
      response => {
        approved_txn_amount_m2: Float | nil,
        approved_txn_amount_m2_30d: Float | nil,
        approved_txn_amount_m2_7d: Float | nil,
        approved_txn_amount_m2_90d: Float | nil,
        approved_txn_count: Integer | nil,
        approved_txn_count_30d: Integer | nil,
        approved_txn_count_7d: Integer | nil,
        approved_txn_count_90d: Integer | nil,
        avg_transaction_amount: Float | nil,
        avg_transaction_amount_30d: Float | nil,
        avg_transaction_amount_7d: Float | nil,
        avg_transaction_amount_90d: Float | nil,
        distinct_country_count: Integer | nil,
        distinct_mcc_count: Integer | nil,
        first_txn_at: Time | nil,
        is_first_transaction: Lithic::Internal::Type::Boolean | nil,
        last_cp_country: String | nil,
        last_cp_postal_code: String | nil,
        last_cp_timestamp: Time | nil,
        last_txn_approved_at: Time | nil,
        seen_countries: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        seen_mccs: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        seen_merchants: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        stdev_transaction_amount: Float | nil,
        stdev_transaction_amount_30d: Float | nil,
        stdev_transaction_amount_7d: Float | nil,
        stdev_transaction_amount_90d: Float | nil,
        three_ds_success_count: Integer | nil,
        three_ds_success_rate: Float | nil,
        three_ds_total_count: Integer | nil,
        time_since_last_transaction_days: Float | nil
      }
    end
  end

  def test_retrieve_spend_limits
    response = @lithic.cards.retrieve_spend_limits("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::CardSpendLimits
    end

    assert_pattern do
      response => {
        available_spend_limit: Lithic::CardSpendLimits::AvailableSpendLimit,
        spend_limit: Lithic::CardSpendLimits::SpendLimit | nil,
        spend_velocity: Lithic::CardSpendLimits::SpendVelocity | nil
      }
    end
  end

  def test_retrieve_with_pan
    response = @lithic.cards.retrieve_with_pan("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_search_by_pan_required_params
    response = @lithic.cards.search_by_pan(pan: "4111111289144142")

    assert_pattern do
      response => Lithic::Card
    end
  end

  def test_web_provision
    response = @lithic.cards.web_provision("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Models::CardWebProvisionResponse
    end

    assert_pattern do
      case response
      in Lithic::Models::CardWebProvisionResponse::AppleWebPushProvisioningResponse
      in Lithic::Models::CardWebProvisionResponse::GoogleWebPushProvisioningResponse
      end
    end
  end
end
