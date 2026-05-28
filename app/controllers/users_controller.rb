class UsersController < ApplicationController
  before_action :authenticate_user!, only: [:index, :edit_profile, :update_profile]

  def index
    if admin_user? == false
      redirect_to("/", { :alert => "Only admins can view the users directory." })
      return
    end

    if params.fetch("query_username", "").present?
      search_term = params.fetch("query_username")

      matching_users = User.where("username ILIKE ?", "%#{search_term}%")
    else
      matching_users = User.all
    end

    @list_of_users = matching_users.order({ :created_at => :desc })

    render({ :template => "users/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_users = User.where({ :id => the_id })

    @the_user = matching_users.at(0)

    render({ :template => "users/show" })
  end

  def edit_profile
    @the_user = current_user

    render({ :template => "users/edit_profile" })
  end

  def update_profile
    the_user = current_user

    the_user.username = params.fetch("query_username")
    the_user.bio = params.fetch("query_bio")
    the_user.profile_photo_url = params.fetch("query_profile_photo_url")
    the_user.instagram_username = params.fetch("query_instagram_username")

    if the_user.valid?
      the_user.save
      redirect_to("/users/#{the_user.id}", { :notice => "Profile updated successfully." })
    else
      redirect_to("/my_profile", { :alert => the_user.errors.full_messages.to_sentence })
    end
  end
end
