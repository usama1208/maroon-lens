# == Schema Information
#
# Table name: comments
#
#  id                :bigint           not null, primary key
#  body              :text
#  created_at        :datetime         not null
#  updated_at        :datetime         not null
#  parent_comment_id :integer
#  photo_id          :integer
#  user_id           :integer
#
class Comment < ApplicationRecord
  belongs_to :user, required: true, class_name: "User", foreign_key: "user_id"
  belongs_to :photo, required: true, class_name: "Photo", foreign_key: "photo_id"

  belongs_to :parent_comment, class_name: "Comment", foreign_key: "parent_comment_id", optional: true
  has_many :replies, class_name: "Comment", foreign_key: "parent_comment_id", dependent: :destroy

  validates :body, presence: true
end
