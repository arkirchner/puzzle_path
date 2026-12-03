require "test_helper"

class SessionsTest < ActionDispatch::IntegrationTest
  test "a name starts a session with access to puzzles and creation" do
    post "/session", params: { name: "  Sam  " }
    follow_redirect!

    assert_response :success
    assert_select "h1", "Graphical puzzles"
    assert_select "nav", text: /Sam/
    assert_select "a", "Create a puzzle"
  end

  test "a blank name keeps the visitor on the name form" do
    post "/session", params: { name: "   " }

    assert_response :unprocessable_content
    assert_select "input[name='name']"
  end
end
