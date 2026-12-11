class Member < ApplicationRecord
  # 通常のバリデーション
  validates :name, presence: true, length: { in: 1..20 }, uniqueness: true
  validates :height, presence: { message: "を入力してください（1以上の数値）" }
  validates :weight, presence: { message: "を入力してください（1以上の数値）" }

  # カスタムバリデーション
  validate :height_must_be_at_least_one
  validate :weight_must_be_at_least_one

  private

  def height_must_be_at_least_one
    if height.present? && height < 1
      errors.add(:height, "は1以上の値を入力してください")
    end
  end

  def weight_must_be_at_least_one
    if weight.present? && weight < 1
      errors.add(:weight, "は1以上の値を入力してください")
    end
  end
end