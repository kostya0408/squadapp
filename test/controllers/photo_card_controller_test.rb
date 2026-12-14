require "test_helper"

class PhotoCardControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get photo_card_index_url
    assert_response :success
  end
end
