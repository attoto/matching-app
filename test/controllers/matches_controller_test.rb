require "test_helper"

class MatchesControllerTest < ActionDispatch::IntegrationTest
  test "ログイン中のユーザーは自分がuser側のマッチングを確認できる" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    get matches_path

    assert_response :success
    assert_select "a[href=?]", user_path(users(:one)),
                  text: users(:one).nickname
  end

  test "ログイン中のユーザーは自分がmatched_user側のマッチングを確認できる" do
    sign_in(users(:one))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    get matches_path

    assert_response :success
    assert_select "a[href=?]", user_path(users(:two)),
                  text: users(:two).nickname
  end

  test "他のユーザー同士のマッチングは表示されない" do
    sign_in(users(:three))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    get matches_path

    assert_response :success
    assert_select "p", text: "まだマッチングしていません。"
  end

  test "ログインしていない場合はマッチング一覧を確認できない" do
    get matches_path

    assert_redirected_to login_path
  end
end
