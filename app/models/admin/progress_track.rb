class Admin::ProgressTrack < ApplicationRecord
  has_many :progress_entries, -> { order(recorded_at: :asc) }, class_name: "Admin::ProgressEntry", dependent: :destroy

  validates :title, presence: true
  validates :category, presence: true
end
