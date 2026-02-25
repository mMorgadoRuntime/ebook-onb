class Ebook < ApplicationRecord
  validates :title, presence: true
  validates :workflow_status, inclusion: { in: %w[draft pending live] }

  belongs_to :owner, class_name: "User"

  has_many :purchases
  has_many :users, through: :purchases

  has_many :ebook_tags, dependent: :destroy
  has_many :tags, through: :ebook_tags

  has_one_attached :cover

  def owned_by?(user)
    owner_id == user&.id
  end

  def purchased_by?(user)
    purchases.exists?(user_id: user&.id)
  end

  def tag_list
    tags.pluck(:name).join(", ")
  end

  def tag_list=(tag_names)
    self.tags = tag_names.to_s.split(",").map(&:strip).reject(&:blank?).map do |name|
      Tag.find_or_create_by(name: name)
    end
  end

  scope :tagged_with_any, ->(tag_names) {
    joins(:tags).where(tags: { name: tag_names }).distinct
  }

  scope :with_author_any, ->(authors) {
    where(author: authors)
  }
end
