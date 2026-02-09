class Comment < ApplicationRecord
  belongs_to :ticket

  validates :content, presence: true, length: { minimum: 2, maximum: 1000 }
end
