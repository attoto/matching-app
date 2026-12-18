require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  # 新規登録画面が正常に表示されること
  test "should get new" do
    get signup_url
    assert_response :success
  end

  # ユーザー登録が成功し、自動ログインできること
  test "should create user and log in" do
    assert_difference("User.count", 1) do
      post signup_url, params: {
        user: {
          nickname: "登録テストユーザー",
          email: "signup-test@example.com",
          password: "password123",
          password_confirmation: "password123",
          gender: "女性",
          birthday: "1999-06-15",
          prefecture: "東京都",
          introduction: "テスト用の自己紹介です。"
        }
      }
    end

    assert_redirected_to root_url

    follow_redirect!

    assert_response :success
    assert_select "header", text: /登録テストユーザー さん/
  end

  # ニックネームが未入力の場合、ユーザー登録に失敗すること
  test "should not create user without a nickname" do
    assert_no_difference("User.count") do
      post signup_url, params: {
        user: {
          nickname: nil,
          email: "no-nickname@example.com",
          password: "password123",
          password_confirmation: "password123",
          gender: "女性",
          birthday: "1999-06-15",
          prefecture: "東京都"
        }
      }
    end

    assert_response :unprocessable_entity
  end

  # メールアドレスが重複している場合、ユーザー登録に失敗すること
  test "should not create user with a duplicate email" do
    existing_user = users(:one)

    assert_no_difference("User.count") do
      post signup_url, params: {
        user: {
          nickname: "別のユーザー",
          email: existing_user.email,
          password: "password123",
          password_confirmation: "password123",
          gender: "女性",
          birthday: "1999-06-15",
          prefecture: "東京都"
        }
      }
    end

    assert_response :unprocessable_entity
  end
end
