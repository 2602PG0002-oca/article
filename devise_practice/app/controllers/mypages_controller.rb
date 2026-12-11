class MypagesController < ApplicationController
  before_action :require_login_to_root

  def show
    @user = current_user
  end
end