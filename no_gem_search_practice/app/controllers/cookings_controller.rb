class CookingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_cooking, only: %i[show edit update destroy]

  def index
    @cookings = Cooking.includes(:user, :genre)
                       .search_by_title(params[:title])
                       .search_by_genre(params[:genre_id])
                       .order(created_at: :desc)
  end

  def show
  end

  def new
    @cooking = current_user.cookings.build
  end

  def create
    @cooking = current_user.cookings.build(cooking_params)
    if @cooking.save
      redirect_to cooking_path(@cooking), notice: "料理を登録しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @cooking.update(cooking_params)
      redirect_to cooking_path(@cooking), notice: "料理を更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @cooking.destroy
    redirect_to cookings_path, notice: "料理を削除しました。"
  end

  private

  def set_cooking
    @cooking = Cooking.find(params[:id])
  end

  def cooking_params
    params.require(:cooking).permit(:title, :content, :genre_id)
  end
end