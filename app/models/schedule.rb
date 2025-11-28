class Schedule < ApplicationRecord
  # 必須
  validates :title, :start_date, :end_date, presence: true

  # タイトル最大20文字
  validates :title, length: { maximum: 20 }

  # メモ最大500文字（空はOK）
  validates :memo, length: { maximum: 500 }, allow_blank: true

  # 終了日は開始日以降（同じ日もOK）
  validates :end_date,
            comparison: { greater_than_or_equal_to: :start_date }
end
