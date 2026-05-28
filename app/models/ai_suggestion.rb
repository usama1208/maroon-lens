# == Schema Information
#
# Table name: ai_suggestions
#
#  id              :bigint           not null, primary key
#  response        :text
#  suggestion_type :string
#  tone            :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#  photo_id        :integer
#  user_id         :integer
#
class AiSuggestion < ApplicationRecord
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
  belongs_to :photo, required: true, class_name: "Photo", foreign_key: "photo_id"

  validates :suggestion_type, presence: true
  validates :tone, presence: true
  validates :response, presence: true
end
