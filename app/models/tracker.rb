class Tracker < ApplicationRecord
  # belongs_to :personal_goal, counter_cache: true
  belongs_to :personal_goal
  has_one :user, through: :personal_goals
  has_one_attached :image do |attachable|
    attachable.variant :image, resize_to_limit: [1000, 1000]
  end

  def progress
    (self.personal_goal.trackers[0].measure - self.personal_goal.trackers[-1].measure).abs
  end

  validates :measure, presence: true

end
