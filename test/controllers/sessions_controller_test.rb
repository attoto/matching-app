require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  # ログイン画面が正常に表示されること
  test "should get new" do
    get login_url
    assert_response :success
  end

  # 正しいメールアドレスとパスワードでログインできること
  test "should log in with valid email and password" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    assert_redirected_to users_url

    follow_redirect!

    assert_response :success
    assert_select "header", text: /#{user.nickname} さん/
  end

  # 間違ったパスワードではログインできないこと
  test "should not log in with invalid password" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "wrong-password"
    }

    assert_response :unprocessable_entity
    assert_select "p", text: "メールアドレスまたはパスワードが正しくありません。"
  end

  # 存在しないメールアドレスではログインできないこと
  test "should not log in with an unknown email" do
    post login_url, params: {
      email: "unknown@example.com",
      password: "password123"
    }

    assert_response :unprocessable_entity
    assert_select "p", text: "メールアドレスまたはパスワードが正しくありません。"
  end

  # ログアウトするとログイン状態が解除されること
  test "should log out" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    assert_redirected_to users_url

    delete logout_url

    assert_redirected_to login_url

    get root_url

    assert_redirected_to login_url
  end

  # ログイン後にユーザーが認証済みになること
  test "ログインするとユーザーが認証済みになること" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    assert_redirected_to users_url

    follow_redirect!

    assert_response :success
    assert_select "header", text: /#{user.nickname} さん/
  end
end
