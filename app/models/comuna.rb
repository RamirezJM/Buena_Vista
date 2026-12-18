class Comuna < ApplicationRecord
  has_many :buildings, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: { case_sensitive: false }
end
