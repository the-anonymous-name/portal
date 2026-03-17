class Employee < ApplicationRecord
  belongs_to :user
  belongs_to :department

  has_many :bills, through: :user

  validates :first_name, :last_name, :email, :designation, presence: true
  validates :email, uniqueness: { case_sensitive: false }

  def full_name
    [first_name, last_name].join(" ")
  end
end
