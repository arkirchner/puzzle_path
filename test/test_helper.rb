ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"
require "webmock/minitest"

WebMock.disable_net_connect!(allow_localhost: true)
Rails.configuration.x.puzzle_ai_provider = "openai"
Rails.configuration.x.puzzle_ai_model = nil
RubyLLM.configure do |config|
  config.openai_api_key = "puzzle-test-key"
  config.openrouter_api_key = "puzzle-openrouter-test-key"
end

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end
