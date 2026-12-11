class Genre < ApplicationRecord
  has_many :cookings, dependent: :destroy

  validates :name, presence: true, uniqueness: true

  # collection_select の :genre_name 呼び出しに対応
  def genre_name
    name
  end
end