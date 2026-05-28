class ApplicationController < ActionController::Base
  def admin_user?
    current_user.present? && current_user.admin == true
  end

  helper_method :admin_user?
end
