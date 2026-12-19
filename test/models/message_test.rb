require "test_helper"

class MessageTest < ActiveSupport::TestCase
  test "送信者と受信者が異なる場合はメッセージを保存できる" do
    message = Message.new(
      sender: users(:two),
      receiver: users(:four),
      content: "こんにちは！"
    )

    assert message.valid?
  end

  test "メッセージ本文が空の場合は保存できない" do
    message = Message.new(
      sender: users(:two),
      receiver: users(:four),
      content: ""
    )

    assert_not message.valid?
    assert_not_empty message.errors[:content]
  end

  test "自分自身にはメッセージを送信できない" do
    message = Message.new(
      sender: users(:two),
      receiver: users(:two),
      content: "こんにちは！"
    )

    assert_not message.valid?
    assert_includes message.errors[:receiver],
                    "に自分自身を指定することはできません"
  end

  test "メッセージ本文が空白だけの場合は保存できない" do
    message = Message.new(
      sender: users(:two),
      receiver: users(:four),
      content: "   "
    )

    assert_not message.valid?
  end
end
