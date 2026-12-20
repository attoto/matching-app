require "test_helper"

class MessagesControllerTest < ActionDispatch::IntegrationTest
  # マッチングした相手とのメッセージ一覧を表示できること
  test "マッチングした相手とのメッセージ一覧を表示できる" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    get user_messages_path(users(:one))

    assert_response :success
    assert_select "h1", "#{users(:one).nickname} さんとのメッセージ"
  end

  # マッチングした相手にメッセージを送信できること
  test "マッチングした相手にメッセージを送信できる" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    assert_difference("Message.count", 1) do
      post user_messages_path(users(:one)),
           params: {
             message: {
               content: "こんにちは！"
             }
           }
    end

    assert_redirected_to user_messages_path(users(:one))
  end

  # 送信者や受信者を不正に指定しても偽装できないこと
  test "送信者や受信者を不正に指定しても偽装できない" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    assert_difference("Message.count", 1) do
      post user_messages_path(users(:one)),
           params: {
             message: {
               content: "こんにちは！",
               sender_id: users(:four).id,
               receiver_id: users(:four).id
             }
           }
    end

    message = Message.last

    assert_equal users(:two), message.sender
    assert_equal users(:one), message.receiver
  end

  # 空のメッセージは送信できないこと
  test "空のメッセージは送信できない" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    assert_no_difference("Message.count") do
      post user_messages_path(users(:one)),
           params: {
             message: {
               content: ""
             }
           }
    end

    assert_response :unprocessable_entity
  end

  # HTMLやJavaScriptを含むメッセージが実行されない形で表示されること
  test "HTMLやJavaScriptを含むメッセージは実行されない形で表示される" do
    sign_in(users(:two))

    Match.create!(
      user: users(:two),
      matched_user: users(:one)
    )

    script_content = "<script>alert('xss')</script>"

    post user_messages_path(users(:one)),
         params: {
           message: {
             content: script_content
           }
         }

    follow_redirect!

    assert_response :success
    assert_select "p", text: script_content
    assert_select "p script", count: 0
  end

  # マッチングしていない相手のメッセージ一覧を表示できないこと
  test "マッチングしていない相手のメッセージ一覧は表示できない" do
    sign_in(users(:two))

    get user_messages_path(users(:four))

    assert_redirected_to matches_path
  end

  # マッチングしていない相手にはメッセージを送信できないこと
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

  # ログインしていない場合はメッセージ一覧を表示できないこと
  test "ログインしていない場合はメッセージ一覧を表示できない" do
    get user_messages_path(users(:one))

    assert_redirected_to login_path
  end

  # ログインしていない場合はメッセージを送信できないこと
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

  # 存在しないユーザーIDを指定した場合、404になること
  test "存在しないユーザーIDを指定した場合、404になること" do
    sign_in(users(:two))

    assert_no_difference("Message.count") do
      get user_messages_path(user_id: 999999)
    end

    assert_response :not_found
  end
end
