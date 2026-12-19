class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    receiver = User.find(params[:receiver_id])
    like = current_user.sent_likes.build(receiver: receiver)

    if like.save
      match = Match.create_if_mutual!(current_user, receiver)

      notice = if match
        "マッチングしました！"
      else
        "いいねしました。"
      end

      redirect_back fallback_location: users_path, notice: notice
    else
      redirect_back fallback_location: users_path,
                    alert: like.errors.full_messages.to_sentence
    end
  end

  def destroy
    like = current_user.sent_likes.find(params[:id])
    like.destroy

    redirect_back fallback_location: users_path, notice: "いいねを取り消しました。"
  end
end
