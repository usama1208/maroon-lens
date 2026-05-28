# == Schema Information
#
# Table name: photos
#
#  id            :bigint           not null, primary key
#  caption       :text
#  image_url     :string
#  location_name :string
#  created_at    :datetime         not null
#  updated_at    :datetime         not null
#  theme_id      :integer
#  user_id       :integer
#
class Photo < ApplicationRecord
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
  belongs_to :theme, required: true, class_name: "Theme", foreign_key: "theme_id"

  has_many :comments, class_name: "Comment", foreign_key: "photo_id", dependent: :destroy
  has_many :likes, class_name: "Like", foreign_key: "photo_id", dependent: :destroy
  has_many :ai_suggestions, class_name: "AiSuggestion", foreign_key: "photo_id", dependent: :destroy

  has_many :likers, through: :likes, source: :user

  validates :image_url, presence: true
  validates :caption, presence: true
  validates :image_url, :theme_id, presence: true
end
