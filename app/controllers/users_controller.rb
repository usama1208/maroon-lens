class UsersController < ApplicationController
  before_action :authenticate_user!, only: [:index, :my_profile, :edit_profile, :update_profile]

  def index
    search_term = params.fetch("query_username", "")

    if search_term.present?
      matching_users = User.where("username ILIKE ?", "%#{search_term}%")
    elsif admin_user?
      matching_users = User.all
    else
      matching_users = User.none
    end

    @query_username = search_term
    @list_of_users = matching_users.order({ :created_at => :desc })

    render({ :template => "users/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_users = User.where({ :id => the_id })

    @the_user = matching_users.at(0)

    render({ :template => "users/show" })
  end

  def my_profile
    @the_user = current_user

    render({ :template => "users/my_profile" })
  end

  def edit_profile
    @the_user = current_user

    render({ :template => "users/edit_profile" })
  end

  def update_profile
    the_user = current_user

    the_user.username = params.fetch("query_username", "")
    the_user.bio = params.fetch("query_bio", "")

    if params.fetch("query_profile_photo_file", nil).present?
      uploaded_image = Cloudinary::Uploader.upload(params.fetch("query_profile_photo_file").tempfile)
      the_user.profile_photo_url = uploaded_image.fetch("secure_url")
    end

    the_user.instagram_username = params.fetch("query_instagram_username", "")

    if the_user.valid?
      the_user.save
      redirect_to("/my_profile", { :notice => "Profile updated successfully." })
    else
      redirect_to("/my_profile/edit", { :alert => the_user.errors.full_messages.to_sentence })
    end
  end
end
