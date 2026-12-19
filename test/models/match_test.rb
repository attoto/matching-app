require "test_helper"

class MatchTest < ActiveSupport::TestCase
  test "正常なマッチングを登録できる" do
    match = Match.new(
      user: users(:two),
      matched_user: users(:one)
    )

    assert match.valid?
  end

  test "自分自身とのマッチングは登録できない" do
    match = Match.new(
      user: users(:two),
      matched_user: users(:two)
    )

    assert_not match.valid?
  end

  test "同じユーザー同士のマッチングを重複登録できない" do
    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    duplicate_match = Match.new(
      user: users(:two),
      matched_user: users(:one)
    )

    assert_not duplicate_match.valid?
  end

  test "ユーザーの順番が逆でも重複登録できない" do
    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    duplicate_match = Match.new(
      user: users(:one),
      matched_user: users(:two)
    )

    assert_not duplicate_match.valid?
  end

  test "片方だけがいいねしている場合はマッチングを作成しない" do
    match = Match.create_if_mutual!(users(:two), users(:one))

    assert_nil match
    assert_equal 0, Match.count
  end

  test "相互にいいねしている場合はマッチングを作成する" do
    Like.create!(
      sender: users(:one),
      receiver: users(:two)
    )

    match = Match.create_if_mutual!(users(:two), users(:one))

    assert_instance_of Match, match
    assert_equal 1, Match.count
  end

  test "同じ相互いいねでマッチングを重複作成しない" do
    Like.create!(
      sender: users(:one),
      receiver: users(:two)
    )

    first_match = Match.create_if_mutual!(users(:two), users(:one))
    second_match = Match.create_if_mutual!(users(:one), users(:two))

    assert_equal first_match.id, second_match.id
    assert_equal 1, Match.count
  end
end
