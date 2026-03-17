class ApplicationController < ActionController::Base
  before_action :set_current_user

  helper_method :current_user, :signed_in?

  private

  def current_user
    @current_user
  end

  def signed_in?
    current_user.present?
  end

  def require_login
    return if signed_in?

    redirect_to new_session_path, alert: "Please sign in to continue."
  end

  def require_admin!
    return if current_user&.admin?

    redirect_to root_path, alert: "You do not have access to that page."
  end

  def require_employee!
    return if current_user&.employee?

    redirect_to root_path, alert: "You do not have access to that page."
  end

  def redirect_authenticated_user
    redirect_to root_path if signed_in?
  end

  def set_current_user
    @current_user = User.find_by(id: session[:user_id])
  end
end
