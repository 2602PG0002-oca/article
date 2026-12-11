class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  before_action :configure_permitted_parameters, if: :devise_controller?

  def after_sign_up_path_for(resource)
    mypage_path
  end

  def after_sign_in_path_for(resource)
    mypage_path
  end

  def after_sign_out_path_for(resource_or_scope)
    root_path
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: %i[name email content])
    devise_parameter_sanitizer.permit(:sign_in, keys: %i[name])
    devise_parameter_sanitizer.permit(:account_update, keys: %i[name email content])
  end

  def require_login_to_root
    redirect_to root_path, alert: "ログインしてください。" unless user_signed_in?
  end
end