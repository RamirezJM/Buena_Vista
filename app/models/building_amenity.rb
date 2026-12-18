class BuildingAmenity < ApplicationRecord
  belongs_to :building
  belongs_to :amenity

  validates :amenity_id, uniqueness: { scope: :building_id }
end
