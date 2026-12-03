class GraphicalPuzzle::Generation
  class Error < StandardError; end

  DESCRIPTION_LENGTH = 1_000
  DEFAULT_MODELS = {
    "openai" => "gpt-4.1-mini",
    "openrouter" => "openai/gpt-4.1-mini"
  }.freeze

  class Schema < Schematist::Schema
    string :title, description: "Title under 81 characters"
    array :areas, of: :string, description: "1 to 6 distinct drop-area names under 25 characters"
    array :shapes do
      object do
        string :name, description: "Distinct shape name under 25 characters, such as Red circle"
        string :kind, enum: GraphicalPuzzle::Definition::KINDS
        string :color, enum: GraphicalPuzzle::Definition::COLORS.keys
        integer :area, description: "Number of the correct drop area, starting at 1"
      end
    end
  end

  def self.generate(description)
    unless description.present? && description.size <= DESCRIPTION_LENGTH
      raise Error, "Enter a description of up to #{DESCRIPTION_LENGTH} characters."
    end

    response = chat.with_instructions(<<~PROMPT).with_schema(Schema).with_max_output_tokens(1_500).ask(description)
      Create one drag-and-drop puzzle for students with 1 to 6 shapes.
      Make the correct placements inferable from the labels. Use plain text labels and no markup.
    PROMPT
    definition = response.parsed
    unless GraphicalPuzzle::Definition.new(definition).valid?
      raise Error, "AI returned an invalid puzzle. Try a simpler description."
    end

    definition
  rescue JSON::ParserError
    raise Error, "AI returned an invalid puzzle. Try a simpler description."
  rescue RubyLLM::ConfigurationError, RubyLLM::ModelNotFoundError
    raise Error, "AI generation needs an API key for the selected provider and a supported model."
  rescue RubyLLM::Error
    raise Error, "AI generation is temporarily unavailable. Try again."
  end

  def self.chat
    settings = Rails.configuration.x
    provider = settings.puzzle_ai_provider
    default_model = DEFAULT_MODELS.fetch(provider) do
      raise Error, "Set PUZZLE_AI_PROVIDER to openai or openrouter."
    end
    chat = RubyLLM.chat(
      model: settings.puzzle_ai_model.presence || default_model,
      provider: provider.to_sym, protocol: :chat_completions
    )
    chat.with_provider_options(provider: { require_parameters: true }) if provider == "openrouter"
    chat
  end
  private_class_method :chat
end
