require "test_helper"

class LikeTest < ActiveSupport::TestCase
  test "異性へのいいねは有効である" do
    like = Like.new(
      sender: users(:two),
      receiver: users(:four)
    )

    assert like.valid?
  end

  test "自分自身へのいいねは無効である" do
    like = Like.new(
      sender: users(:two),
      receiver: users(:two)
    )

    assert_not like.valid?
  end

  test "同性へのいいねは無効である" do
    like = Like.new(
      sender: users(:two),
      receiver: users(:three)
    )

    assert_not like.valid?
  end

  test "同じ相手へのいいねは重複登録できない" do
    like = Like.new(
      sender: users(:two),
      receiver: users(:one)
    )

    assert_not like.valid?
  end

  test "送信者と受信者を取得できる" do
    like = likes(:one)

    assert_equal users(:two), like.sender
    assert_equal users(:one), like.receiver
  end
end
