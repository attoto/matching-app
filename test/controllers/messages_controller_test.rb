require "test_helper"

class MessagesControllerTest < ActionDispatch::IntegrationTest
  test "マッチング済みの相手とのメッセージ一覧を表示できる" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    Message.create!(
      sender: users(:two),
      receiver: users(:one),
      content: "こんにちは！"
    )

    Message.create!(
      sender: users(:one),
      receiver: users(:two),
      content: "こんにちは！"
    )

    get user_messages_path(users(:one))

    assert_response :success
    assert_select "body", text: /こんにちは！/
  end

  test "マッチング済みの相手にメッセージを送信できる" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    assert_difference("Message.count", 1) do
      post user_messages_path(users(:one)),
           params: {
             message: {
               content: "よろしくお願いします！"
             }
           }
    end

    message = Message.last

    assert_equal users(:two), message.sender
    assert_equal users(:one), message.receiver
    assert_equal "よろしくお願いします！", message.content
    assert_redirected_to user_messages_path(users(:one))
  end

  test "マッチングしていない相手のメッセージ一覧は表示できない" do
    sign_in(users(:two))

    get user_messages_path(users(:four))

    assert_redirected_to matches_path
  end

  test "マッチングしていない相手にはメッセージを送信できない" do
    sign_in(users(:two))

    assert_no_difference("Message.count") do
      post user_messages_path(users(:four)),
           params: {
             message: {
               content: "こんにちは！"
             }
           }
    end

    assert_redirected_to matches_path
  end

  test "ログインしていない場合はメッセージ一覧を表示できない" do
    get user_messages_path(users(:one))

    assert_redirected_to login_path
  end

  test "ログインしていない場合はメッセージを送信できない" do
    assert_no_difference("Message.count") do
      post user_messages_path(users(:one)),
           params: {
             message: {
               content: "こんにちは！"
             }
           }
    end

    assert_redirected_to login_path
  end
end
