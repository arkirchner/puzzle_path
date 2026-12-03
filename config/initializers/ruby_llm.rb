Rails.configuration.x.puzzle_ai_provider = ENV.fetch("PUZZLE_AI_PROVIDER", "openai")
Rails.configuration.x.puzzle_ai_model = ENV["PUZZLE_AI_MODEL"]

RubyLLM.configure do |config|
  config.openai_api_key = ENV["OPENAI_API_KEY"]
  config.openrouter_api_key = ENV["OPENROUTER_API_KEY"]
  config.request_timeout = 25
  config.max_retries = 0
end
