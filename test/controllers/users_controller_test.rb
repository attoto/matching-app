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

    assert_redirected_to users_url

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

  # 女性ユーザーには男性ユーザーだけが表示されること
  test "should show male users when logged in as female" do
    current_user = users(:one)

    post login_path, params: {
      email: current_user.email,
      password: "password123"
    }

    get users_path

    assert_response :success
    assert_select "h5", text: users(:two).nickname
    assert_select "h5", { text: current_user.nickname, count: 0 }
  end

  # 男性ユーザーには女性ユーザーだけが表示されること
  test "should show female users when logged in as male" do
    current_user = users(:two)

    post login_path, params: {
      email: current_user.email,
      password: "password123"
    }

    get users_path

    assert_response :success
    assert_select "h5", text: users(:one).nickname
    assert_select "h5", { text: current_user.nickname, count: 0 }
  end

  # 都道府県を指定すると、その地域のユーザーだけが表示されること
  test "should filter users by prefecture" do
    current_user = users(:one)

    post login_path, params: {
      email: current_user.email,
      password: "password123"
    }

    get users_path, params: {
      prefecture: "東京都"
    }

    assert_response :success
    assert_select "h5", text: users(:three).nickname
    assert_select "h5", text: users(:two).nickname, count: 0
    assert_select "h5", text: current_user.nickname, count: 0
  end

  # 該当するユーザーがいない場合、検索結果が0件になること
  test "should show no users when no users match the prefecture" do
    current_user = users(:one)

    post login_path, params: {
      email: current_user.email,
      password: "password123"
    }

    get users_path, params: {
      prefecture: "沖縄県"
    }

    assert_response :success
    assert_select "p", text: "該当するユーザーが見つかりませんでした。"
  end

  # ログインしていない場合、ユーザー検索画面からログイン画面へリダイレクトされること
  test "should redirect to login when accessing index without login" do
    get users_path

    assert_redirected_to login_path
  end

  # ログインしていない場合、プロフィール詳細画面からログイン画面へリダイレクトされること
  test "should redirect to login when accessing show without login" do
    get user_path(users(:two))

    assert_redirected_to login_path
  end

  # 同性ユーザーのプロフィール詳細にはアクセスできないこと
  test "should not show same gender user's profile" do
    current_user = users(:one)

    post login_path, params: {
      email: current_user.email,
      password: "password123"
    }

    get user_path(users(:four))

    assert_response :not_found
  end

  # 存在しないユーザーIDを指定した場合、404になること
  test "should return not found for nonexistent user" do
    sign_in(users(:two))

    get user_path(id: 999999)

    assert_response :not_found
  end
end
