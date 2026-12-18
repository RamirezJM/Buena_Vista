class Amenity < ApplicationRecord
  has_many :building_amenities, dependent: :destroy
  has_many :buildings, through: :building_amenities

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
