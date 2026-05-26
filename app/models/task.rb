class Task < ApplicationRecord
  belongs_to :user

  enum :status, { pending: 0, completed: 1 }
  enum :priority, { low: 0, medium: 1, high: 2 }

  validates :title, presence: true, length: { maximum: 120 }
  validates :description, length: { maximum: 1_000 }, allow_blank: true
  validates :status, :priority, presence: true

  scope :ordered, -> { order(Arel.sql("due_date IS NULL"), due_date: :asc, created_at: :desc) }
end
