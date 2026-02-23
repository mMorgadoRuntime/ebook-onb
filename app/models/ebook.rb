class Ebook < ApplicationRecord
  validates :title, presence: true
  validates :workflow_status, inclusion: { in: %w[draft pending live] }

  belongs_to :owner, class_name: "User"

  has_many :purchases
  has_many :users, through: :purchases
end
