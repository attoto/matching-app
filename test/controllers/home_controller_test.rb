require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  # ログインしているユーザーはトップページを表示できること
  test "should get index when logged in" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    get root_url

    assert_response :success
    assert_select "header", text: /#{user.nickname} さん/
  end

  # ログインしていないユーザーはログイン画面に移動すること
  test "should redirect to login when not logged in" do
    get root_url

    assert_redirected_to login_url
  end
end
