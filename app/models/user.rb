class User < ApplicationRecord
  has_secure_password

  validates :username, presence: true

  # Maybe this is duplicated because of the has_secure_password?
  validates :password, presence: true

  validates :role, inclusion: { in: %w[buyer seller] }

  has_one_attached :avatar

  has_many :purchases
  has_many :ebooks, through: :purchases
end
