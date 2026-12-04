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
    respond_to do |format|
      if @tracker.save
        format.html { redirect_to personal_goal_path(@personal_goal), notice: "Tracker was successfully created." }
        format.json { render personal_goal_path(@personal_goal), status: :created, location: personal_goal_path(@personal_goal) }
      else
        format.html { redirect_to personal_goal_path(@personal_goal), notice: "Tracker could not be created." }
        format.json { render json: @tracker.errors, status: :unprocessable_content }
      end
    end
  end

  def show
  end

  private

  def tracker_params
    params.require(:tracker).permit(:measure, :image)
  end

  def set_personal_goal
     @personal_goal = PersonalGoal.find(params[:personal_goal_id])
  end
  def set_tracker
    @tracker = Tracker.find(params[:id])
  end


end
