# == Schema Information
#
# Table name: themes
#
#  id          :bigint           not null, primary key
#  category    :string
#  description :text
#  theme_date  :date
#  title       :string
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#
class Theme < ApplicationRecord
  has_many :photos, class_name: "Photo", foreign_key: "theme_id", dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true
  validates :theme_date, presence: true
end
