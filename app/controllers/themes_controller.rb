class ThemesController < ApplicationController
  before_action :authenticate_user!, only: [:create, :update, :destroy]

  def index
    today = Date.current

    @todays_theme = Theme.where({ :theme_date => today }).order({ :created_at => :desc }).at(0)

    if @todays_theme.present?
      matching_themes = Theme.where.not({ :id => @todays_theme.id })
    else
      matching_themes = Theme.all
    end

    @older_themes = matching_themes.order({ :theme_date => :desc })

    render({ :template => "theme_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_themes = Theme.where({ :id => the_id })

    @the_theme = matching_themes.at(0)

    render({ :template => "theme_templates/show" })
  end

  def create
    if admin_user? == false
      redirect_to("/themes", { :alert => "Only admins can create themes." })
      return
    end

    the_theme = Theme.new
    the_theme.title = params.fetch("query_title")
    the_theme.description = params.fetch("query_description")
    the_theme.theme_date = params.fetch("query_theme_date")
    the_theme.category = params.fetch("query_category")

    if the_theme.valid?
      the_theme.save
      redirect_to("/themes", { :notice => "Theme created successfully." })
    else
      redirect_to("/themes", { :alert => the_theme.errors.full_messages.to_sentence })
    end
  end

  def update
    if admin_user? == false
      redirect_to("/themes", { :alert => "Only admins can update themes." })
      return
    end

    the_id = params.fetch("path_id")
    the_theme = Theme.where({ :id => the_id }).at(0)

    the_theme.title = params.fetch("query_title")
    the_theme.description = params.fetch("query_description")
    the_theme.theme_date = params.fetch("query_theme_date")
    the_theme.category = params.fetch("query_category")

    if the_theme.valid?
      the_theme.save
      redirect_to("/themes/#{the_theme.id}", { :notice => "Theme updated successfully." })
    else
      redirect_to("/themes/#{the_theme.id}", { :alert => the_theme.errors.full_messages.to_sentence })
    end
  end

  def destroy
    if admin_user? == false
      redirect_to("/themes", { :alert => "Only admins can delete themes." })
      return
    end

    the_id = params.fetch("path_id")
    the_theme = Theme.where({ :id => the_id }).at(0)

    the_theme.destroy

    redirect_to("/themes", { :notice => "Theme deleted successfully." })
  end
end
