require "test_helper"

class LikesControllerTest < ActionDispatch::IntegrationTest
  test "ログイン中のユーザーは異性にいいねできる" do
    sign_in(users(:two))

    assert_difference("Like.count", 1) do
      post likes_path, params: { receiver_id: users(:four).id }
    end

    assert_redirected_to users_path
  end

  test "ログイン中のユーザーはいいねを取り消せる" do
    sign_in(users(:two))

    like = likes(:one)

    assert_difference("Like.count", -1) do
      delete like_path(like)
    end

    assert_redirected_to users_path
  end

  test "他のユーザーが送ったいいねは取り消せない" do
    sign_in(users(:two))

    like = likes(:two)

    assert_no_difference("Like.count") do
      delete like_path(like)
    end

    assert_response :not_found
  end

  test "ログインしていない場合はいいねできない" do
    assert_no_difference("Like.count") do
      post likes_path, params: { receiver_id: users(:four).id }
    end

    assert_redirected_to login_path
  end
end
