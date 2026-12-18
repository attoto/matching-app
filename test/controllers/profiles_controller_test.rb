require "test_helper"

class ProfilesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)

    post login_path, params: {
      email: @user.email,
      password: "password123"
    }
  end

  test "should get show" do
    get profile_path

    assert_response :success
    assert_select "h2", @user.nickname
  end

  test "should get edit" do
    get profile_edit_path

    assert_response :success
  end

  test "should update profile" do
    patch profile_path, params: {
      user: {
        nickname: "更新後のユーザー",
        gender: "女性",
        birthday: "2000-01-01",
        prefecture: "千葉県",
        introduction: "更新テストです。"
      }
    }

    assert_redirected_to profile_path

    @user.reload

    assert_equal "更新後のユーザー", @user.nickname
    assert_equal "女性", @user.gender
    assert_equal Date.new(2000, 1, 1), @user.birthday
    assert_equal "千葉県", @user.prefecture
    assert_equal "更新テストです。", @user.introduction
  end

  test "should redirect to login when not logged in" do
    reset!

    get profile_path

    assert_redirected_to login_path
  end
end
