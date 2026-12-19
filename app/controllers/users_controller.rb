class UsersController < ApplicationController
  before_action :authenticate_user!, only: [ :index, :show ]

  def index
    @users = search_users
    @prefectures = User::PREFECTURES
    @sent_likes_by_receiver_id = current_user.sent_likes.index_by(&:receiver_id)
  end

  def show
    @user = search_users.find(params[:id])
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      reset_session
      session[:user_id] = @user.id
      redirect_to users_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def search_users
    opposite_gender =
      if current_user.gender == "男性"
        "女性"
      else
        "男性"
      end

    users = User.where(gender: opposite_gender)
                .where.not(id: current_user.id)

    if params[:prefecture].present?
      users = users.where(prefecture: params[:prefecture])
    end

    users
  end

  def user_params
    params.require(:user).permit(
      :nickname,
      :email,
      :password,
      :password_confirmation,
      :gender,
      :birthday,
      :prefecture,
      :introduction
    )
  end
end
