# typed: strict
# frozen_string_literal: true

module VcrHelper
  sig { params(block: T.proc.void).void }
  def with_real_ci_connections(&block)
    if ENV.fetch("REMOTE_TESTS_ENABLED", nil)
      VCR.turned_off(ignore_cassettes: true) do
        WebMock.enable_net_connect!
        block.call
      rescue NoMethodError => e
        # While VCR is off, `use_cassette` calls `run_failed!` on a nil
        # cassette, hiding the error the block actually raised.
        Kernel.raise(T.must(e.cause)) if e.name == :run_failed! && e.receiver.nil? && e.cause

        Kernel.raise
      end
    else
      yield
    end
  ensure
    WebMock.disable_net_connect!
  end
end

VCR.configure do |config|
  config.cassette_library_dir = "test/cassettes"
  config.hook_into(:webmock)
  config.default_cassette_options = { record: :once }

  config.filter_sensitive_data("<BEARER_TOKEN>") do |interaction|
    auths = interaction.request.headers["Authorization"].first
    if (match = auths.match(/^Bearer\s+([^,\s]+)/))
      match.captures.first
    end
  end

  config.filter_sensitive_data("<USER_NAME>") do |interaction|
    if interaction.request.uri == "https://dev.lunchmoney.app/v1/me"
      response = JSON.parse(interaction.response.body)
      response["user_name"]
    end
  end

  config.filter_sensitive_data("<USER_EMAIL>") do |interaction|
    if interaction.request.uri == "https://dev.lunchmoney.app/v1/me"
      response = JSON.parse(interaction.response.body)
      response["user_email"]
    end
  end
end
