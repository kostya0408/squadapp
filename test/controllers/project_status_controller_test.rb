require "test_helper"

class ProjectStatusControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get project_status_index_url
    assert_response :success
  end
end
