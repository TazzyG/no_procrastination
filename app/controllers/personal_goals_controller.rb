class PersonalGoalsController < ApplicationController
  before_action :set_personal_goal, only: %i[ show edit update destroy ]

  def index
    @personal_goals = PersonalGoal.all
  end

  def show
  end

  def new
    @personal_goal = PersonalGoal.new
  end

  def edit
  end

  def create
    @personal_goal = PersonalGoal.new(personal_goal_params)
    @personal_goal.user_id = current_user.id
    respond_to do |format|
      if @personal_goal.save
        format.html { redirect_to personal_goals_path, notice: "personal goal
         was successfully created." }
        format.json { render :show, status: :created, location: @personal_goal
       }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @personal_goal
        .errors, status: :unprocessable_content }
      end
    end
  end

  def update
    respond_to do |format|
      if @personal_goal.update(personal_goal_params)
        format.html { redirect_to @personal_goal, notice: "personal goal
         was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @personal_goal
       }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @personal_goal
        .errors, status: :unprocessable_content }
      end
    end
  end

  def destroy
    @personal_goal
    .destroy!

    respond_to do |format|
      format.html { redirect_to personal_goalers_path, notice: "personal goal
       was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    def set_personal_goal
      @personal_goal = PersonalGoal.find(params.expect(:id))
    end


    def personal_goal_params
      params.expect(personal_goal: [ :name, :category ])
    end
end
