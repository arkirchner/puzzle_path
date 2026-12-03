require "application_system_test_case"

class GraphicalPuzzlesSystemTest < ApplicationSystemTestCase
  test "a user can create, publish, and solve a puzzle in the same session" do
    definition = {
      title: "Match a shape", areas: [ "Circles", "Squares" ],
      shapes: [ { name: "Red circle", kind: "circle", color: "red", area: 1 } ]
    }
    stub_request(:post, "https://api.openai.com/v1/chat/completions").to_return(
      headers: { "Content-Type" => "application/json" },
      body: {
        id: "chatcmpl-puzzle", model: "gpt-4.1-mini",
        choices: [ { message: { role: "assistant", content: definition.to_json }, finish_reason: "stop" } ]
      }.to_json
    )

    visit root_path
    fill_in "Name", with: "Sam"
    click_button "Continue"
    click_link "Create a puzzle"
    fill_in "Puzzle description", with: "Match a circle to the circle area"
    click_button "Generate draft"
    assert_selector "svg[aria-label='Puzzle board'] circle"
    fill_in "Title", with: "Circle matching"
    click_button "Save draft"
    assert_text "Draft saved."
    find_by_id("shape_kind_1").select("triangle")
    find_by_id("shape_area_1").select("Drop area 2")
    fill_in "Drop area 1", with: "Triangles"
    click_button "Save draft"
    assert_selector "svg[aria-label='Puzzle board'] polygon"
    assert_text "Triangles"
    assert_selector :select, "Correct area", selected: "Drop area 2"
    click_button "Publish"

    assert_selector "h1", exact_text: "Circle matching"
    assert_text "Puzzle published."
    drag_shape_to_area(1, 2)
    click_button "Check"
    assert_selector "turbo-frame[role='status']", exact_text: "Passed"
  end

  test "a user can adjust the same arrangement and pass on a retry" do
    puzzle = GraphicalPuzzle.create!(
      definition: {
        "title" => "Match two shapes", "areas" => [ "Circles", "Squares" ],
        "shapes" => [
          { "name" => "Red circle", "kind" => "circle", "color" => "red", "area" => 1 },
          { "name" => "Blue square", "kind" => "square", "color" => "blue", "area" => 2 }
        ]
      },
      published_at: Time.current
    )

    visit graphical_puzzle_path(puzzle)
    fill_in "Name", with: "Avery"
    click_button "Continue"

    assert_current_path graphical_puzzle_path(puzzle)
    drag_shape_to_area(1, 2)
    drag_shape_to_area(2, 2)
    click_button "Check"
    assert_selector "turbo-frame[role='status']", exact_text: "Not passed"

    drag_shape_to_area(1, 1)
    click_button "Check"
    assert_selector "turbo-frame[role='status']", exact_text: "Passed"
  end

  private

  def drag_shape_to_area(shape_number, area_number)
    shape = find("g[data-puzzle-attempt-target='shape'][data-number='#{shape_number}']")
    area = find("rect[data-puzzle-attempt-target='area'][data-number='#{area_number}']")
    page.driver.browser.action.move_to(shape.native).click_and_hold.move_to(area.native).release.perform
  end
end
