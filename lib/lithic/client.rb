# frozen_string_literal: true

module Lithic
  class Client < Lithic::Internal::Transport::BaseClient
    # Default max number of retries to attempt after a failed retryable request.
    DEFAULT_MAX_RETRIES = 2

    # Default per-request timeout.
    DEFAULT_TIMEOUT_IN_SECONDS = 60.0

    # Default initial retry delay in seconds.
    # Overall delay is calculated using exponential backoff + jitter.
    DEFAULT_INITIAL_RETRY_DELAY = 0.5

    # Default max retry delay in seconds.
    DEFAULT_MAX_RETRY_DELAY = 8.0

    # rubocop:disable Style/MutableConstant
    # @type [Hash{Symbol=>String}]
    ENVIRONMENTS = {production: "https://api.lithic.com", sandbox: "https://sandbox.lithic.com"}
    # rubocop:enable Style/MutableConstant

    # @return [String]
    attr_reader :api_key

    # @return [String, nil]
    attr_reader :webhook_secret

    # @return [Lithic::Resources::Accounts]
    attr_reader :accounts

    # @return [Lithic::Resources::AccountHolders]
    attr_reader :account_holders

    # @return [Lithic::Resources::AuthRules]
    attr_reader :auth_rules

    # @return [Lithic::Resources::TransactionMonitoring]
    attr_reader :transaction_monitoring

    # @return [Lithic::Resources::AuthStreamEnrollment]
    attr_reader :auth_stream_enrollment

    # @return [Lithic::Resources::TokenizationDecisioning]
    attr_reader :tokenization_decisioning

    # @return [Lithic::Resources::Tokenizations]
    attr_reader :tokenizations

    # @return [Lithic::Resources::Cards]
    attr_reader :cards

    # @return [Lithic::Resources::CardAuthorizations]
    attr_reader :card_authorizations

    # @return [Lithic::Resources::CardBulkOrders]
    attr_reader :card_bulk_orders

    # @return [Lithic::Resources::Balances]
    attr_reader :balances

    # @return [Lithic::Resources::Disputes]
    attr_reader :disputes

    # @return [Lithic::Resources::DisputesV2]
    attr_reader :disputes_v2

    # @return [Lithic::Resources::Events]
    attr_reader :events

    # @return [Lithic::Resources::Transfers]
    attr_reader :transfers

    # @return [Lithic::Resources::FinancialAccounts]
    attr_reader :financial_accounts

    # @return [Lithic::Resources::Transactions]
    attr_reader :transactions

    # @return [Lithic::Resources::ResponderEndpoints]
    attr_reader :responder_endpoints

    # @return [Lithic::Resources::IPRanges]
    attr_reader :ip_ranges

    # @return [Lithic::Resources::ExternalBankAccounts]
    attr_reader :external_bank_accounts

    # @return [Lithic::Resources::BlockchainRecipients]
    attr_reader :blockchain_recipients

    # @return [Lithic::Resources::Payments]
    attr_reader :payments

    # @return [Lithic::Resources::ThreeDS]
    attr_reader :three_ds

    # @return [Lithic::Resources::Reports]
    attr_reader :reports

    # @return [Lithic::Resources::CardPrograms]
    attr_reader :card_programs

    # @return [Lithic::Resources::DigitalCardArt]
    attr_reader :digital_card_art

    # @return [Lithic::Resources::BookTransfers]
    attr_reader :book_transfers

    # @return [Lithic::Resources::CreditProducts]
    attr_reader :credit_products

    # @return [Lithic::Resources::ExternalPayments]
    attr_reader :external_payments

    # @return [Lithic::Resources::ManagementOperations]
    attr_reader :management_operations

    # @return [Lithic::Resources::InternalTransaction]
    attr_reader :internal_transaction

    # @return [Lithic::Resources::FundingEvents]
    attr_reader :funding_events

    # @return [Lithic::Resources::Fraud]
    attr_reader :fraud

    # @return [Lithic::Resources::NetworkPrograms]
    attr_reader :network_programs

    # @return [Lithic::Resources::Holds]
    attr_reader :holds

    # @return [Lithic::Resources::AccountActivity]
    attr_reader :account_activity

    # @return [Lithic::Resources::TransferLimits]
    attr_reader :transfer_limits

    # @return [Lithic::Resources::Webhooks]
    attr_reader :webhooks

    # Status of api
    #
    # @overload api_status(request_options: {})
    #
    # @param request_options [Lithic::RequestOptions, Hash{Symbol=>Object}, nil]
    #
    # @return [Lithic::Models::APIStatus]
    #
    # @see Lithic::Models::ClientAPIStatusParams
    def api_status(params = {})
      request(method: :get, path: "v1/status", model: Lithic::APIStatus, options: params[:request_options])
    end

    # @api private
    #
    # @return [Hash{String=>String}]
    private def auth_headers
      {"authorization" => @api_key}
    end

    # Creates and returns a new client for interacting with the API.
    #
    # @param api_key [String, nil] Defaults to `ENV["LITHIC_API_KEY"]`
    #
    # @param webhook_secret [String, nil] Defaults to `ENV["LITHIC_WEBHOOK_SECRET"]`
    #
    # @param environment [:production, :sandbox, nil] Specifies the environment to use for the API.
    #
    # Each environment maps to a different base URL:
    #
    # - `production` corresponds to `https://api.lithic.com`
    # - `sandbox` corresponds to `https://sandbox.lithic.com`
    #
    # @param base_url [String, nil] Override the default base URL for the API, e.g.,
    # `"https://api.example.com/v2/"`. Defaults to `ENV["LITHIC_BASE_URL"]`
    #
    # @param max_retries [Integer] Max number of retries to attempt after a failed retryable request.
    #
    # @param timeout [Float]
    #
    # @param initial_retry_delay [Float]
    #
    # @param max_retry_delay [Float]
    #
    # @param idempotency_header [String]
    def initialize(
      api_key: ENV["LITHIC_API_KEY"],
      webhook_secret: ENV["LITHIC_WEBHOOK_SECRET"],
      environment: nil,
      base_url: ENV["LITHIC_BASE_URL"],
      max_retries: self.class::DEFAULT_MAX_RETRIES,
      timeout: self.class::DEFAULT_TIMEOUT_IN_SECONDS,
      initial_retry_delay: self.class::DEFAULT_INITIAL_RETRY_DELAY,
      max_retry_delay: self.class::DEFAULT_MAX_RETRY_DELAY,
      idempotency_header: "Idempotency-Key"
    )
      base_url ||= Lithic::Client::ENVIRONMENTS.fetch(environment&.to_sym || :production) do
        message = "environment must be one of #{Lithic::Client::ENVIRONMENTS.keys}, got #{environment}"
        raise ArgumentError.new(message)
      end

      if api_key.nil?
        raise ArgumentError.new("api_key is required, and can be set via environ: \"LITHIC_API_KEY\"")
      end

      headers = {}
      custom_headers_env = ENV["LITHIC_CUSTOM_HEADERS"]
      unless custom_headers_env.nil?
        parsed = {}
        custom_headers_env.split("\n").each do |line|
          colon = line.index(":")
          unless colon.nil?
            parsed[line[0...colon].strip] = line[(colon + 1)..].strip
          end
        end
        headers = parsed.merge(headers)
      end

      @api_key = api_key.to_s
      @webhook_secret = webhook_secret&.to_s

      super(
        base_url: base_url,
        timeout: timeout,
        max_retries: max_retries,
        initial_retry_delay: initial_retry_delay,
        max_retry_delay: max_retry_delay,
        headers: headers,
        idempotency_header: idempotency_header
      )

      @accounts = Lithic::Resources::Accounts.new(client: self)
      @account_holders = Lithic::Resources::AccountHolders.new(client: self)
      @auth_rules = Lithic::Resources::AuthRules.new(client: self)
      @transaction_monitoring = Lithic::Resources::TransactionMonitoring.new(client: self)
      @auth_stream_enrollment = Lithic::Resources::AuthStreamEnrollment.new(client: self)
      @tokenization_decisioning = Lithic::Resources::TokenizationDecisioning.new(client: self)
      @tokenizations = Lithic::Resources::Tokenizations.new(client: self)
      @cards = Lithic::Resources::Cards.new(client: self)
      @card_authorizations = Lithic::Resources::CardAuthorizations.new(client: self)
      @card_bulk_orders = Lithic::Resources::CardBulkOrders.new(client: self)
      @balances = Lithic::Resources::Balances.new(client: self)
      @disputes = Lithic::Resources::Disputes.new(client: self)
      @disputes_v2 = Lithic::Resources::DisputesV2.new(client: self)
      @events = Lithic::Resources::Events.new(client: self)
      @transfers = Lithic::Resources::Transfers.new(client: self)
      @financial_accounts = Lithic::Resources::FinancialAccounts.new(client: self)
      @transactions = Lithic::Resources::Transactions.new(client: self)
      @responder_endpoints = Lithic::Resources::ResponderEndpoints.new(client: self)
      @ip_ranges = Lithic::Resources::IPRanges.new(client: self)
      @external_bank_accounts = Lithic::Resources::ExternalBankAccounts.new(client: self)
      @blockchain_recipients = Lithic::Resources::BlockchainRecipients.new(client: self)
      @payments = Lithic::Resources::Payments.new(client: self)
      @three_ds = Lithic::Resources::ThreeDS.new(client: self)
      @reports = Lithic::Resources::Reports.new(client: self)
      @card_programs = Lithic::Resources::CardPrograms.new(client: self)
      @digital_card_art = Lithic::Resources::DigitalCardArt.new(client: self)
      @book_transfers = Lithic::Resources::BookTransfers.new(client: self)
      @credit_products = Lithic::Resources::CreditProducts.new(client: self)
      @external_payments = Lithic::Resources::ExternalPayments.new(client: self)
      @management_operations = Lithic::Resources::ManagementOperations.new(client: self)
      @internal_transaction = Lithic::Resources::InternalTransaction.new(client: self)
      @funding_events = Lithic::Resources::FundingEvents.new(client: self)
      @fraud = Lithic::Resources::Fraud.new(client: self)
      @network_programs = Lithic::Resources::NetworkPrograms.new(client: self)
      @holds = Lithic::Resources::Holds.new(client: self)
      @account_activity = Lithic::Resources::AccountActivity.new(client: self)
      @transfer_limits = Lithic::Resources::TransferLimits.new(client: self)
      @webhooks = Lithic::Resources::Webhooks.new(client: self)
    end
  end
end
