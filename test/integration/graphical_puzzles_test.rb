require "test_helper"

class GraphicalPuzzlesTest < ActionDispatch::IntegrationTest
  test "any named session can edit and publish a draft that another session can then solve" do
    definition = {
      "title" => "Match a shape", "areas" => [ "Circles", "Squares" ],
      "shapes" => [ { "name" => "Red circle", "kind" => "circle", "color" => "red", "area" => 1 } ]
    }
    post session_path, params: { name: "Sam" }
    post graphical_puzzles_path, params: { graphical_puzzle: definition }
    follow_redirect!
    puzzle = GraphicalPuzzle.drafts.sole
    other_browser = open_session
    other_browser.post session_path, params: { name: "Avery" }

    other_browser.get graphical_puzzle_path(puzzle)
    other_browser.assert_response :not_found
    other_browser.post check_graphical_puzzle_path(puzzle), params: { arrangement: [ "1" ] }
    other_browser.assert_response :not_found
    other_browser.get edit_graphical_puzzle_path(puzzle)
    other_browser.assert_response :success
    other_browser.patch graphical_puzzle_path(puzzle), params: { graphical_puzzle: definition, intent: "publish" }
    other_browser.assert_redirected_to graphical_puzzle_path(puzzle)

    get graphical_puzzle_path(puzzle)
    assert_response :success
    assert_select "article svg[aria-label='Puzzle board'] circle", count: 1
    post check_graphical_puzzle_path(puzzle), params: { arrangement: [ "1" ] }
    assert_select "[role='status']", "Passed"
  end
end
