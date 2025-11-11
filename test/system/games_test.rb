require "application_system_test_case"

class GamesTest < ApplicationSystemTestCase
  # Add tests here (below)
  test "Going to /new gives us a new random grid to play with" do
    visit new_url
    assert test: "New game"
    assert_selector ".bg-success", count: 10
    fill_in "input-user", with: "TOV"
    click_on "Play"
    assert_text "Sorry but"
  end
end
