# frozen_string_literal: true

require_relative "../../test_helper"

class Lithic::Test::Resources::AuthRules::V2Test < Lithic::Test::ResourceTest
  def test_create_required_params
    response =
      @lithic.auth_rules.v2.create(
        body: {
          entities: {},
          parameters: {period: {duration: 10, type: :CUSTOM}, scope: :CARD},
          type: :VELOCITY_LIMIT
        }
      )

    assert_pattern do
      response => Lithic::AuthRules::AuthRule
    end

    assert_pattern do
      response => {
        token: String,
        account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        current_version: Lithic::AuthRules::AuthRule::CurrentVersion | nil,
        draft_version: Lithic::AuthRules::AuthRule::DraftVersion | nil,
        entities: Lithic::AuthRules::AuthRuleEntitiesResponse,
        event_stream: Lithic::AuthRules::EventStream,
        lithic_managed: Lithic::Internal::Type::Boolean,
        name: String | nil,
        program_level: Lithic::Internal::Type::Boolean,
        state: Lithic::AuthRules::AuthRule::State,
        type: Lithic::AuthRules::AuthRule::Type,
        excluded_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_retrieve
    response = @lithic.auth_rules.v2.retrieve("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::AuthRules::AuthRule
    end

    assert_pattern do
      response => {
        token: String,
        account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        current_version: Lithic::AuthRules::AuthRule::CurrentVersion | nil,
        draft_version: Lithic::AuthRules::AuthRule::DraftVersion | nil,
        entities: Lithic::AuthRules::AuthRuleEntitiesResponse,
        event_stream: Lithic::AuthRules::EventStream,
        lithic_managed: Lithic::Internal::Type::Boolean,
        name: String | nil,
        program_level: Lithic::Internal::Type::Boolean,
        state: Lithic::AuthRules::AuthRule::State,
        type: Lithic::AuthRules::AuthRule::Type,
        excluded_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_update_required_params
    response = @lithic.auth_rules.v2.update("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e", body: {})

    assert_pattern do
      response => Lithic::AuthRules::AuthRule
    end

    assert_pattern do
      response => {
        token: String,
        account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        current_version: Lithic::AuthRules::AuthRule::CurrentVersion | nil,
        draft_version: Lithic::AuthRules::AuthRule::DraftVersion | nil,
        entities: Lithic::AuthRules::AuthRuleEntitiesResponse,
        event_stream: Lithic::AuthRules::EventStream,
        lithic_managed: Lithic::Internal::Type::Boolean,
        name: String | nil,
        program_level: Lithic::Internal::Type::Boolean,
        state: Lithic::AuthRules::AuthRule::State,
        type: Lithic::AuthRules::AuthRule::Type,
        excluded_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_list
    response = @lithic.auth_rules.v2.list

    assert_pattern do
      response => Lithic::Internal::CursorPage
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Lithic::AuthRules::AuthRule
    end

    assert_pattern do
      row => {
        token: String,
        account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        current_version: Lithic::AuthRules::AuthRule::CurrentVersion | nil,
        draft_version: Lithic::AuthRules::AuthRule::DraftVersion | nil,
        entities: Lithic::AuthRules::AuthRuleEntitiesResponse,
        event_stream: Lithic::AuthRules::EventStream,
        lithic_managed: Lithic::Internal::Type::Boolean,
        name: String | nil,
        program_level: Lithic::Internal::Type::Boolean,
        state: Lithic::AuthRules::AuthRule::State,
        type: Lithic::AuthRules::AuthRule::Type,
        excluded_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_delete
    response = @lithic.auth_rules.v2.delete("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => nil
    end
  end

  def test_draft
    response = @lithic.auth_rules.v2.draft("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::AuthRules::AuthRule
    end

    assert_pattern do
      response => {
        token: String,
        account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        current_version: Lithic::AuthRules::AuthRule::CurrentVersion | nil,
        draft_version: Lithic::AuthRules::AuthRule::DraftVersion | nil,
        entities: Lithic::AuthRules::AuthRuleEntitiesResponse,
        event_stream: Lithic::AuthRules::EventStream,
        lithic_managed: Lithic::Internal::Type::Boolean,
        name: String | nil,
        program_level: Lithic::Internal::Type::Boolean,
        state: Lithic::AuthRules::AuthRule::State,
        type: Lithic::AuthRules::AuthRule::Type,
        excluded_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_list_results
    response = @lithic.auth_rules.v2.list_results

    assert_pattern do
      response => Lithic::Internal::CursorPage
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Lithic::Models::AuthRules::V2ListResultsResponse
    end

    assert_pattern do
      case row
      in Lithic::Models::AuthRules::V2ListResultsResponse::AuthorizationResult
      in Lithic::Models::AuthRules::V2ListResultsResponse::AsaFallbackAuthorizationResult
      in Lithic::Models::AuthRules::V2ListResultsResponse::Authentication3DSResult
      in Lithic::Models::AuthRules::V2ListResultsResponse::TokenizationResult
      in Lithic::Models::AuthRules::V2ListResultsResponse::ACHResult
      in Lithic::Models::AuthRules::V2ListResultsResponse::CardTransactionUpdateResult
      in Lithic::Models::AuthRules::V2ListResultsResponse::ACHPaymentUpdateResult
      end
    end
  end

  def test_list_versions
    response = @lithic.auth_rules.v2.list_versions("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Models::AuthRules::V2ListVersionsResponse
    end

    assert_pattern do
      response => {
        data: ^(Lithic::Internal::Type::ArrayOf[Lithic::AuthRules::AuthRuleVersion])
      }
    end
  end

  def test_promote
    response = @lithic.auth_rules.v2.promote("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::AuthRules::AuthRule
    end

    assert_pattern do
      response => {
        token: String,
        account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        current_version: Lithic::AuthRules::AuthRule::CurrentVersion | nil,
        draft_version: Lithic::AuthRules::AuthRule::DraftVersion | nil,
        entities: Lithic::AuthRules::AuthRuleEntitiesResponse,
        event_stream: Lithic::AuthRules::EventStream,
        lithic_managed: Lithic::Internal::Type::Boolean,
        name: String | nil,
        program_level: Lithic::Internal::Type::Boolean,
        state: Lithic::AuthRules::AuthRule::State,
        type: Lithic::AuthRules::AuthRule::Type,
        excluded_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_retrieve_features
    response = @lithic.auth_rules.v2.retrieve_features("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::Models::AuthRules::V2RetrieveFeaturesResponse
    end

    assert_pattern do
      response => {
        evaluated: Time,
        features: ^(Lithic::Internal::Type::ArrayOf[Lithic::Models::AuthRules::V2RetrieveFeaturesResponse::Feature])
      }
    end
  end

  def test_retrieve_report_required_params
    response =
      @lithic.auth_rules.v2.retrieve_report(
        "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e",
        begin_: "2019-12-27",
        end_: "2019-12-27"
      )

    assert_pattern do
      response => Lithic::Models::AuthRules::V2RetrieveReportResponse
    end

    assert_pattern do
      response => {
        auth_rule_token: String,
        begin_: Date,
        daily_statistics: ^(Lithic::Internal::Type::ArrayOf[Lithic::Models::AuthRules::V2RetrieveReportResponse::DailyStatistic]),
        end_: Date
      }
    end
  end

  def test_update_entities
    response = @lithic.auth_rules.v2.update_entities("182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e")

    assert_pattern do
      response => Lithic::AuthRules::AuthRule
    end

    assert_pattern do
      response => {
        token: String,
        account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]),
        current_version: Lithic::AuthRules::AuthRule::CurrentVersion | nil,
        draft_version: Lithic::AuthRules::AuthRule::DraftVersion | nil,
        entities: Lithic::AuthRules::AuthRuleEntitiesResponse,
        event_stream: Lithic::AuthRules::EventStream,
        lithic_managed: Lithic::Internal::Type::Boolean,
        name: String | nil,
        program_level: Lithic::Internal::Type::Boolean,
        state: Lithic::AuthRules::AuthRule::State,
        type: Lithic::AuthRules::AuthRule::Type,
        excluded_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_business_account_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil,
        excluded_card_tokens: ^(Lithic::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end
end
