class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :recoverable, :rememberable, :validatable

  enum :role, { seller: 0, admin: 1 }, prefix: true

  def admin?
    role_admin?
  end
end
