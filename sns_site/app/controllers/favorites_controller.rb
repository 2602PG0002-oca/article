class FavoritesController < ApplicationController
  before_action :require_login_to_root
  before_action :set_favorite, only: %i[show edit update]

  def index
    @favorites = Favorite.includes(:user, :post).all
  end

  def show
  end

  def new
    @favorite = Favorite.new
  end

  def edit
  end

  def create
    if params[:post_id].present?
      post = Post.find(params[:post_id])
      current_user.favorites.find_or_create_by(post: post)
      redirect_to post_path(post), notice: "お気に入りに登録しました。"
    else
      @favorite = current_user.favorites.build(favorite_params)
      if @favorite.save
        redirect_to @favorite, notice: "お気に入りを登録しました。"
      else
        render :new, status: :unprocessable_entity
      end
    end
  end

  def update
    if @favorite.update(favorite_params)
      redirect_to @favorite, notice: "お気に入りを更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if params[:post_id].present?
      post = Post.find(params[:post_id])
      favorite = current_user.favorites.find_by(post: post)
      favorite&.destroy
      redirect_to post_path(post), notice: "お気に入りを解除しました。"
    else
      @favorite = Favorite.find(params[:id])
      @favorite.destroy!
      redirect_to favorites_path, status: :see_other, notice: "お気に入りを削除しました。"
    end
  end

  private

  def set_favorite
    @favorite = Favorite.find(params[:id])
  end

  def favorite_params
    params.require(:favorite).permit(:user_id, :post_id)
  end
end