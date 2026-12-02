class TrackersController < ApplicationController

  before_action :set_personal_goal, only: [:create]
  require 'date'

  def index
    @trackers = Tracker.all.order('created_at DESC')
  end

  def new
  end

  def create
    @tracker = @personal_goal.trackers.create(tracker_params)
    @tracker.personal_goal_id = @personal_goal.id
    if @tracker.save
      redirect_to personal_goal_path(@personal_goal)
    else
      redirect_to "new"
    end
  end

  def show
  end

  private

  def tracker_params
    params.require(:tracker).permit(:measure)
  end

  def set_personal_goal
     @personal_goal = PersonalGoal.find(params[:personal_goal_id])
  end


end
