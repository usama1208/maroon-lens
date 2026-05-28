class PhotosController < ApplicationController
  before_action :authenticate_user!, only: [:create, :update, :destroy]

  def index
    matching_photos = Photo.all

    @list_of_photos = matching_photos.order({ :created_at => :desc })

    render({ :template => "photo_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_photos = Photo.where({ :id => the_id })

    @the_photo = matching_photos.at(0)

    render({ :template => "photo_templates/show" })
  end

  def create
    the_photo = Photo.new

    if params.fetch("query_image_file", nil).present?
      uploaded_image = Cloudinary::Uploader.upload(params.fetch("query_image_file").tempfile)
      the_photo.image_url = uploaded_image.fetch("secure_url")
    else
      the_photo.image_url = params.fetch("query_image_url", "")
    end

    the_photo.caption = params.fetch("query_caption")
    the_photo.location_name = params.fetch("query_location_name")
    the_photo.user_id = current_user.id
    the_photo.theme_id = params.fetch("query_theme_id")

    if the_photo.valid?
      the_photo.save
      redirect_to("/photos", { :notice => "Photo created successfully." })
    else
      redirect_to("/photos", { :alert => the_photo.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_photo = Photo.where({ :id => the_id }).at(0)

    if the_photo.user_id != current_user.id
      redirect_to("/photos/#{the_photo.id}", { :alert => "You can only edit your own photos." })
      return
    end

    if params.fetch("query_image_file", nil).present?
      uploaded_image = Cloudinary::Uploader.upload(params.fetch("query_image_file").tempfile)
      the_photo.image_url = uploaded_image.fetch("secure_url")
    elsif params.fetch("query_image_url", "").present?
      the_photo.image_url = params.fetch("query_image_url")
    end

    the_photo.caption = params.fetch("query_caption")
    the_photo.location_name = params.fetch("query_location_name")
    the_photo.theme_id = params.fetch("query_theme_id")

    if the_photo.valid?
      the_photo.save
      redirect_to("/photos/#{the_photo.id}", { :notice => "Photo updated successfully." })
    else
      redirect_to("/photos/#{the_photo.id}", { :alert => the_photo.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_photo = Photo.where({ :id => the_id }).at(0)

    if the_photo.user_id != current_user.id
      redirect_to("/photos/#{the_photo.id}", { :alert => "You can only delete your own photos." })
      return
    end

    the_photo.destroy

    redirect_to("/photos", { :notice => "Photo deleted successfully." })
  end
end
