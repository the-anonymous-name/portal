class Bill < ApplicationRecord
  belongs_to :user

  enum :bill_type, { food: 0, travel: 1, others: 2 }, validate: true
  enum :status, { pending: 0, approved: 1, rejected: 2 }, default: :pending, validate: true

  validates :amount, numericality: { greater_than: 0 }
  validates :bill_type, :status, presence: true

  delegate :employee, to: :user, allow_nil: true
end
