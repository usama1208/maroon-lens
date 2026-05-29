class ApplicationController < ActionController::Base
  def admin_user?
    current_user.present? && current_user.admin == true
  end

  helper_method :admin_user?

  def after_sign_up_path_for(resource)
    "/my_profile/edit"
  end

  def after_sign_in_path_for(resource)
    "/photos"
  end
end
