require "test_helper"

class GraphicalPuzzleAuthoringTest < ActionDispatch::IntegrationTest
  setup do
    post session_path, params: { name: "Sam" }
  end

  test "a user can preview and edit a generated draft" do
    provider = stub_generation(puzzle_definition)

    assert_no_difference "GraphicalPuzzle.count" do
      post generate_graphical_puzzles_path, params: { description: "Match two shapes" }
    end

    assert_response :success
    assert_requested provider
    assert_select "svg[aria-label='Puzzle board'] circle", count: 1
    assert_select "input[name='graphical_puzzle[areas][]'][value='First area']"
    assert_select "select[name='graphical_puzzle[shapes][][kind]']", count: 2
    assert_select "select[name='graphical_puzzle[shapes][][area]']", count: 2
  end

  test "a user can generate a structured draft using OpenRouter" do
    settings = Rails.configuration.x
    previous_provider = settings.puzzle_ai_provider
    settings.puzzle_ai_provider = "openrouter"
    provider = stub_request(:post, "https://openrouter.ai/api/v1/chat/completions")
      .with(
        headers: { "Authorization" => "Bearer puzzle-openrouter-test-key" },
        body: hash_including(
          "model" => "openai/gpt-4.1-mini",
          "provider" => { "require_parameters" => true },
          "response_format" => hash_including("type" => "json_schema")
        )
      ).to_return(generation_response(puzzle_definition, model: "openai/gpt-4.1-mini"))

    post generate_graphical_puzzles_path, params: { description: "Match two shapes" }

    assert_response :success
    assert_requested provider
    assert_select "svg[aria-label='Puzzle board'] circle", count: 1
  ensure
    settings.puzzle_ai_provider = previous_provider
  end

  test "a user can reopen a saved draft with their changes" do
    edits = puzzle_definition.merge("title" => "Revised shapes", "areas" => [ "Circles", "Squares" ])

    assert_difference "GraphicalPuzzle.drafts.count", 1 do
      post graphical_puzzles_path, params: { graphical_puzzle: edits }
    end
    follow_redirect!

    assert_select "input[name='graphical_puzzle[title]'][value='Revised shapes']"
    assert_select "input[name='graphical_puzzle[areas][]'][value='Circles']"
    assert_select "button", "Publish"
  end

  test "a provider failure preserves the saved draft" do
    puzzle = GraphicalPuzzle.create!(definition: puzzle_definition)
    provider = stub_request(:post, "https://api.openai.com/v1/chat/completions")
      .to_return(status: 503, headers: { "Content-Type" => "application/json" },
        body: { error: { message: "provider unavailable" } }.to_json)

    post regenerate_graphical_puzzle_path(puzzle), params: { description: "An updated puzzle" }

    assert_response :unprocessable_content
    assert_requested provider
    assert_select "[role='alert']", "AI generation is temporarily unavailable. Try again."
    assert_select "input[name='graphical_puzzle[title]'][value='Match two shapes']"
    assert_equal puzzle_definition, puzzle.reload.definition
  end

  test "generated content with external SVG references is rejected before preview" do
    provider = stub_generation(puzzle_definition.merge("svg" => '<image href="https://example.test/asset.svg"/>'))

    post generate_graphical_puzzles_path, params: { description: "Match two shapes" }

    assert_response :unprocessable_content
    assert_requested provider
    assert_select "[role='alert']", "AI returned an invalid puzzle. Try a simpler description."
    assert_select "svg[aria-label='Puzzle board']", count: 0
  end

  test "unsafe edits cannot replace or publish a saved draft" do
    puzzle = GraphicalPuzzle.create!(definition: puzzle_definition)
    edits = puzzle_definition.merge("title" => '<svg onload="alert(1)">')

    patch graphical_puzzle_path(puzzle), params: { graphical_puzzle: edits }
    assert_response :unprocessable_content
    assert_select "svg[aria-label='Puzzle board']", count: 0
    patch graphical_puzzle_path(puzzle), params: { graphical_puzzle: edits, intent: "publish" }

    assert_response :unprocessable_content
    assert_select "[role='alert']"
    assert_select "svg[aria-label='Puzzle board']", count: 0
    assert_equal puzzle_definition, puzzle.reload.definition
    assert_nil puzzle.published_at
  end

  private

  def puzzle_definition
    {
      "title" => "Match two shapes",
      "areas" => [ "First area", "Second area" ],
      "shapes" => [
        { "name" => "Red circle", "kind" => "circle", "color" => "red", "area" => 1 },
        { "name" => "Blue square", "kind" => "square", "color" => "blue", "area" => 2 }
      ]
    }
  end

  def stub_generation(definition)
    stub_request(:post, "https://api.openai.com/v1/chat/completions")
      .with(body: hash_including("response_format" => hash_including("type" => "json_schema")))
      .to_return(generation_response(definition, model: "gpt-4.1-mini"))
  end

  def generation_response(definition, model:)
    {
      headers: { "Content-Type" => "application/json" },
      body: {
        id: "chatcmpl-puzzle", model: model,
        choices: [ { message: { role: "assistant", content: definition.to_json }, finish_reason: "stop" } ]
      }.to_json
    }
  end
end
