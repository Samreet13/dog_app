class Breed < ApplicationRecord
  belongs_to :category, optional: true

  validates :name, presence: true
  validates :category, presence: true   

  has_many :images
end