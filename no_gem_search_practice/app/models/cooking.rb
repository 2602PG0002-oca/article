class Cooking < ApplicationRecord
  belongs_to :user
  belongs_to :genre

  validates :title, presence: true
  validates :content, presence: true
  validates :genre_id, presence: true

  scope :search_by_title, ->(title) {
    where("title LIKE ?", "%#{sanitize_sql_like(title)}%") if title.present?
  }

  scope :search_by_genre, ->(genre_id) {
    where(genre_id: genre_id) if genre_id.present?
  }
end