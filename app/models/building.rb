class Building < ApplicationRecord
  belongs_to :comuna
  has_many :apartments, dependent: :destroy
  has_many :building_amenities, dependent: :destroy
  has_many :amenities, through: :building_amenities

  validates :name, :address, presence: true
end
