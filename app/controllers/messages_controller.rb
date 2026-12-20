class MessagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_matched_user
  before_action :ensure_matched!

  # メッセージ一覧
  def index
    @messages = Message
      .where(sender: current_user, receiver: @matched_user)
      .or(
        Message.where(sender: @matched_user, receiver: current_user)
      )
      .order(:created_at)

    @message = Message.new
  end

  # メッセージ送信
  def create
    @message = current_user.sent_messages.build(
      receiver: @matched_user,
      content: message_params[:content]
    )

    if @message.save
      redirect_to user_messages_path(@matched_user),
                  notice: "メッセージを送信しました。"
    else
      @messages = Message
        .where(sender: current_user, receiver: @matched_user)
        .or(
          Message.where(sender: @matched_user, receiver: current_user)
        )
        .order(:created_at)

      render :index, status: :unprocessable_entity
    end
  end

  private

  # メッセージの相手を取得
  def set_matched_user
    @matched_user = User.find(params[:user_id])
  end

  # 自分と相手がマッチング済みか確認
  def ensure_matched!
    first_id, second_id = [ current_user.id, @matched_user.id ].sort

    unless Match.exists?(
      user_id: first_id,
      matched_user_id: second_id
    )
      redirect_to matches_path,
                  alert: "マッチングした相手とだけメッセージできます。"
    end
  end

  # 受け取るメッセージの項目を制限
  def message_params
    params.require(:message).permit(:content)
  end
end
