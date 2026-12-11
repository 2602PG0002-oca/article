class MypagesController < ApplicationController
  before_action :require_login_to_root

  def show
    @user = current_user
    @posts = @user.posts.order(created_at: :desc)
    @favorite_posts = @user.favorite_posts.includes(:user).order(created_at: :desc)
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(mypage_params)
      redirect_to mypage_path, notice: "ユーザ情報を更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def mypage_params
    params.require(:user).permit(:name, :content)
  end
end