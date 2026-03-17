class User < ApplicationRecord
  has_one :employee, dependent: :destroy
  has_many :bills, dependent: :destroy

  enum :role, { admin: 0, employee: 1 }, validate: true

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :password_digest, presence: true
  validate :password_length_is_valid

  attr_reader :password

  def password=(value)
    @password = value
    return if value.blank?

    self.password_digest = self.class.password_digest_for(value)
  end

  def authenticate(value)
    return false if value.blank? || password_digest.blank?

    digest = self.class.password_digest_for(value, salt: password_salt)
    ActiveSupport::SecurityUtils.secure_compare(password_digest, digest) ? self : false
  end

  def display_name
    employee? && employee.present? ? employee.full_name : name
  end

  def self.password_digest_for(value, salt: nil)
    salt ||= SecureRandom.hex(16)
    hash = OpenSSL::PKCS5.pbkdf2_hmac(value, salt, 20_000, 32, "sha256").unpack1("H*")
    "#{salt}$#{hash}"
  end

  def password_salt
    password_digest.to_s.split("$").first
  end

  private

  def password_length_is_valid
    return unless new_record? || password.present?
    return if password.to_s.length >= 8

    errors.add(:password, "must be at least 8 characters")
  end
end
