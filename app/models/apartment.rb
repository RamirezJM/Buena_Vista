class Apartment < ApplicationRecord
  belongs_to :building
  has_many_attached :images

  enum :operation_type, { rent: 0, sale: 1 }, prefix: true
  enum :status, { available: 0, rented: 1, sold: 2 }, prefix: true

  validates :number, presence: true, uniqueness: { scope: :building_id }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :bedrooms, :bathrooms, presence: true,
            numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
