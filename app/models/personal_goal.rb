class PersonalGoal < ApplicationRecord
belongs_to :user
has_many :trackers

validates :name, presence: true, uniqueness: true


end
