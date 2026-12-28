class Attendance < ApplicationRecord
  belongs_to :call

  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
