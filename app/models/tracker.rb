class Tracker < ApplicationRecord
  # belongs_to :personal_goal, counter_cache: true
  belongs_to :personal_goal
  has_one :user, through: :personal_goals

  def progress
    (self.personal_goal.trackers[0].measure - self.personal_goal.trackers[-1].measure).abs
  end

  validates :measure, presence: true

end
