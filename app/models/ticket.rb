class Ticket < ApplicationRecord
  has_many :comments, dependent: :destroy

  enum :status, {
    new_ticket: 0,
    in_progress: 1,
    done: 2
  }

  validates :title, presence: true, length: { minimum: 3, maximum: 255 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :status, presence: true
end
