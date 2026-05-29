class AiSuggestionsController < ApplicationController
  before_action :authenticate_user!, only: [:create, :update, :destroy]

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
    the_ai_suggestion.photo_id = params.fetch("query_photo_id").to_i
    the_ai_suggestion.suggestion_type = params.fetch("query_suggestion_type")
    the_ai_suggestion.tone = params.fetch("query_tone")

    photo = Photo.where({ :id => the_ai_suggestion.photo_id }).at(0)

    if photo.user_id != current_user.id
      redirect_to("/photos/#{photo.id}", { :alert => "You can only generate AI suggestions for your own photos." })
      return
    end

    prompt = build_prompt(photo, the_ai_suggestion.suggestion_type, the_ai_suggestion.tone)

    begin
      chat = AI::Chat.new
      chat.user(prompt)

      ai_response = chat.generate!

      the_ai_suggestion.response = ai_response.fetch(:content)
    rescue => exception
      the_ai_suggestion.response = "AI suggestion could not be generated right now. Error: #{exception.message}"
    end

    if the_ai_suggestion.valid?
      the_ai_suggestion.save
      redirect_to("/photos/#{the_ai_suggestion.photo_id}/edit", { :notice => "AI suggestion created successfully." })
    else
      redirect_to("/photos/#{the_ai_suggestion.photo_id}/edit", { :alert => the_ai_suggestion.errors.full_messages.to_sentence })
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
      redirect_to("/photos/#{the_ai_suggestion.photo_id}/edit", { :notice => "AI suggestion updated successfully." })
    else
      redirect_to("/photos/#{the_ai_suggestion.photo_id}/edit", { :alert => the_ai_suggestion.errors.full_messages.to_sentence })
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

    redirect_to("/photos/#{photo_id}/edit", { :notice => "AI suggestion deleted successfully." })
  end

  private

  def build_prompt(photo, suggestion_type, tone)
    if suggestion_type == "caption"
      return "You are helping a UChicago student write a short Instagram-style caption for a campus photo app called Maroon Lens.

Photo details:
Caption written by user: #{photo.caption}
Location: #{photo.location_name}
Theme: #{photo.theme&.title}

Write 3 short caption options.
Tone: #{tone}.
Keep each caption under 12 words.
Do not use hashtags."
    elsif suggestion_type == "feedback"
      return "You are giving crisp, practical feedback to the photographer for a UChicago campus photo app called Maroon Lens.

Photo details:
Caption: #{photo.caption}
Location: #{photo.location_name}
Theme: #{photo.theme&.title}

Give short feedback in 2 sentences maximum.
Focus on the photo as a post: what works well and one specific improvement.
Do not mention tone, persona, or style category.
Do not give caption options."
    else
      return "Write a helpful suggestion for this campus photo: #{photo.caption}"
    end
  end
end
