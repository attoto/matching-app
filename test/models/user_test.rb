require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "user is valid with all required attributes" do
    user = User.new(
      nickname: "テストユーザー",
      email: "test-user@example.com",
      password: "password123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert user.valid?
  end

  test "user is invalid without a nickname" do
    user = User.new(
      nickname: nil,
      email: "test-user@example.com",
      password: "password123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid without an email" do
    user = User.new(
      nickname: "テストユーザー",
      email: nil,
      password: "password123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid with an invalid email format" do
    user = User.new(
      nickname: "テストユーザー",
      email: "invalid-email",
      password: "password123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid with a duplicate email" do
    existing_user = users(:one)

    user = User.new(
      nickname: "別のユーザー",
      email: existing_user.email,
      password: "password123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid with a password shorter than 8 characters" do
    user = User.new(
      nickname: "テストユーザー",
      email: "short-password@example.com",
      password: "abc123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid without a password" do
    user = User.new(
      nickname: "テストユーザー",
      email: "no-password@example.com",
      password: nil,
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid when password confirmation does not match" do
    user = User.new(
      nickname: "テストユーザー",
      email: "password-mismatch@example.com",
      password: "password123",
      password_confirmation: "different123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid without a gender" do
    user = User.new(
      nickname: "テストユーザー",
      email: "no-gender@example.com",
      password: "password123",
      gender: nil,
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid with an unsupported gender" do
    user = User.new(
      nickname: "テストユーザー",
      email: "invalid-gender@example.com",
      password: "password123",
      gender: "その他",
      birthday: Date.new(1999, 6, 15),
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid without a birthday" do
    user = User.new(
      nickname: "テストユーザー",
      email: "no-birthday@example.com",
      password: "password123",
      gender: "女性",
      birthday: nil,
      prefecture: "東京都"
    )

    assert_not user.valid?
  end

  test "user is invalid without a prefecture" do
    user = User.new(
      nickname: "テストユーザー",
      email: "no-prefecture@example.com",
      password: "password123",
      gender: "女性",
      birthday: Date.new(1999, 6, 15),
      prefecture: nil
    )

    assert_not user.valid?
  end

  # パスワードが平文ではなくハッシュ化されて保存されること
  test "password is stored as a hash instead of plain text" do
    user = users(:one)

    assert_not_equal "password123", user.password_digest
    assert user.authenticate("password123")
    assert_not user.authenticate("wrong-password")
  end
end
