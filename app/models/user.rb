class User < ApplicationRecord
  has_secure_password

  validates :nickname, presence: true
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :gender, presence: true,
                      inclusion: { in: %w[男性 女性] }
  validates :birthday, presence: true
  validates :prefecture, presence: true
  validates :password, length: { minimum: 8 }, allow_nil: true
end
