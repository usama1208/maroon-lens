class CommentsController < ApplicationController
  before_action :authenticate_user!, only: [:create, :update, :destroy]

  def index
    matching_comments = Comment.all

    @list_of_comments = matching_comments.order({ :created_at => :desc })

    render({ :template => "comment_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_comments = Comment.where({ :id => the_id })

    @the_comment = matching_comments.at(0)

    render({ :template => "comment_templates/show" })
  end

  def create
    the_comment = Comment.new
    the_comment.body = params.fetch("query_body")
    the_comment.user_id = current_user.id
    the_comment.photo_id = params.fetch("query_photo_id")
    the_comment.parent_comment_id = params.fetch("query_parent_comment_id", nil)

    if the_comment.valid?
      the_comment.save
      redirect_to("/photos/#{the_comment.photo_id}", { :notice => "Comment created successfully." })
    else
      redirect_to("/photos/#{the_comment.photo_id}", { :alert => the_comment.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_comment = Comment.where({ :id => the_id }).at(0)

    if the_comment.user_id != current_user.id
      redirect_to("/photos/#{the_comment.photo_id}", { :alert => "You can only edit your own comments." })
      return
    end

    the_comment.body = params.fetch("query_body")
    the_comment.photo_id = params.fetch("query_photo_id")

    if the_comment.valid?
      the_comment.save
      redirect_to("/photos/#{the_comment.photo_id}", { :notice => "Comment updated successfully." })
    else
      redirect_to("/photos/#{the_comment.photo_id}", { :alert => the_comment.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_comment = Comment.where({ :id => the_id }).at(0)
    photo_id = the_comment.photo_id

    if the_comment.user_id != current_user.id
      redirect_to("/photos/#{photo_id}", { :alert => "You can only delete your own comments." })
      return
    end

    the_comment.destroy

    redirect_to("/photos/#{photo_id}", { :notice => "Comment deleted successfully." })
  end
end
