class UsersController < ApplicationController
  def index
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
end
