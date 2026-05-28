class AiSuggestionsController < ApplicationController
  before_action :authenticate_user!, only: [:create, :destroy]

  def index
    matching_ai_suggestions = AiSuggestion.all

    @list_of_ai_suggestions = matching_ai_suggestions.order({ :created_at => :desc })

    render({ :template => "ai_suggestion_templates/index" })
  end

  def show
    the_id = params.fetch("path_id")

    matching_ai_suggestions = AiSuggestion.where({ :id => the_id })

    @the_ai_suggestion = matching_ai_suggestions.at(0)

    render({ :template => "ai_suggestion_templates/show" })
  end

  def create
    the_ai_suggestion = AiSuggestion.new
    the_ai_suggestion.user_id = current_user.id
    the_ai_suggestion.photo_id = params.fetch("query_photo_id")
    the_ai_suggestion.suggestion_type = params.fetch("query_suggestion_type")
    the_ai_suggestion.tone = params.fetch("query_tone")

    photo = Photo.where({ :id => the_ai_suggestion.photo_id }).at(0)

    if the_ai_suggestion.suggestion_type == "caption"
      the_ai_suggestion.response = "Suggested caption: A campus moment worth remembering — #{photo.caption}"
    elsif the_ai_suggestion.suggestion_type == "feedback"
      the_ai_suggestion.response = "Photo feedback: This feels like a strong Maroon Lens post. The location, theme, and caption work well together."
    else
      the_ai_suggestion.response = "AI suggestion could not be generated."
    end

    if the_ai_suggestion.valid?
      the_ai_suggestion.save
      redirect_to("/photos/#{the_ai_suggestion.photo_id}", { :notice => "AI suggestion created successfully." })
    else
      redirect_to("/photos/#{the_ai_suggestion.photo_id}", { :alert => the_ai_suggestion.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_ai_suggestion = AiSuggestion.where({ :id => the_id }).at(0)

    if the_ai_suggestion.user_id != current_user.id
      redirect_to("/photos/#{the_ai_suggestion.photo_id}", { :alert => "You can only update your own AI suggestions." })
      return
    end

    the_ai_suggestion.suggestion_type = params.fetch("query_suggestion_type")
    the_ai_suggestion.tone = params.fetch("query_tone")
    the_ai_suggestion.response = params.fetch("query_response")

    if the_ai_suggestion.valid?
      the_ai_suggestion.save
      redirect_to("/ai_suggestions/#{the_ai_suggestion.id}", { :notice => "AI suggestion updated successfully." })
    else
      redirect_to("/ai_suggestions/#{the_ai_suggestion.id}", { :alert => the_ai_suggestion.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_ai_suggestion = AiSuggestion.where({ :id => the_id }).at(0)
    photo_id = the_ai_suggestion.photo_id

    if the_ai_suggestion.user_id != current_user.id
      redirect_to("/photos/#{photo_id}", { :alert => "You can only delete your own AI suggestions." })
      return
    end

    the_ai_suggestion.destroy

    redirect_to("/photos/#{photo_id}", { :notice => "AI suggestion deleted successfully." })
  end
end
