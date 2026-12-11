class GenresController < ApplicationController
  before_action :authenticate_user!

  def new
    @genre = Genre.new
  end

  def create
    @genre = Genre.new(genre_params)
    if @genre.save
      redirect_to cookings_path, notice: "ジャンルを登録しました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def genre_params
    params.require(:genre).permit(:name)
  end
end