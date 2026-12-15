class Task < ApplicationRecord
  belongs_to :project

  validates :title, presence: true

  scope :ordered, -> { order(:done, :created_at) }
end
