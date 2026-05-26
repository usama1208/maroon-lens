class AiSuggestionsController < ApplicationController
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
    the_ai_suggestion.photo_id = params.fetch("query_photo_id")
    the_ai_suggestion.user_id = params.fetch("query_user_id")
    the_ai_suggestion.suggestion_type = params.fetch("query_suggestion_type")
    the_ai_suggestion.tone = params.fetch("query_tone")
    the_ai_suggestion.response = params.fetch("query_response")

    if the_ai_suggestion.valid?
      the_ai_suggestion.save
      redirect_to("/ai_suggestions", { :notice => "Ai suggestion created successfully." })
    else
      redirect_to("/ai_suggestions", { :alert => the_ai_suggestion.errors.full_messages.to_sentence })
    end
  end

  def update
    the_id = params.fetch("path_id")
    the_ai_suggestion = AiSuggestion.where({ :id => the_id }).at(0)

    the_ai_suggestion.photo_id = params.fetch("query_photo_id")
    the_ai_suggestion.user_id = params.fetch("query_user_id")
    the_ai_suggestion.suggestion_type = params.fetch("query_suggestion_type")
    the_ai_suggestion.tone = params.fetch("query_tone")
    the_ai_suggestion.response = params.fetch("query_response")

    if the_ai_suggestion.valid?
      the_ai_suggestion.save
      redirect_to("/ai_suggestions/#{the_ai_suggestion.id}", { :notice => "Ai suggestion updated successfully." } )
    else
      redirect_to("/ai_suggestions/#{the_ai_suggestion.id}", { :alert => the_ai_suggestion.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")
    the_ai_suggestion = AiSuggestion.where({ :id => the_id }).at(0)

    the_ai_suggestion.destroy

    redirect_to("/ai_suggestions", { :notice => "Ai suggestion deleted successfully." } )
  end
end
