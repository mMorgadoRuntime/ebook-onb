class Ebook < ApplicationRecord
  validates :title, presence: true
  validates :workflow_status, inclusion: { in: %w[draft pending live] }

  belongs_to :owner, class_name: "User"

  has_many :purchases
  has_many :users, through: :purchases

  has_one_attached :cover

  def owned_by?(user)
    owner_id == user&.id
  end

  def purchased_by?(user)
    purchases.exists?(user_id: user&.id)
  end
end
