class Admin::ProgressEntriesController < Admin::BaseController
  before_action :set_admin_progress_entry, only: %i[ show edit update destroy ]
  before_action :set_progress_track

  def index
    @admin_progress_entries = Admin::ProgressEntry.all

  end

  def show
  end

  def new

  end

  def edit
  end

  def create
    @admin_progress_entry = @admin_progress_tracker.create(admin_progress_tracker_params)

    respond_to do |format|
      if @admin_progress_entry.save
        format.html { redirect_to admin_progress_track_path(@progress_track), notice: "progress_entry
        was successfully created." }
        format.json { render :show, status: :created, location: admin_progress_track_path(@progress_track)}
      else
        format.html { redirect_to admin_progres_path(@admin_progress_entry), notice: 'Oops, entry did not save.' }
        format.json { render json: @admin_progress_entry.errors, status: :unprocessable_entity }
      end
    end
  end

  def update

   respond_to do |format|
      if @admin_progress_entry.update
        format.html { redirect_to admin_progress_track_path(@progress_track), notice: "progress_entry
        was successfully updated." }
        format.json { render :show, status: :updated, location: admin_progress_track_path(@progress_track)}
      else
        format.html { redirect_to admin_progres_path(@admin_progress_entry), notice: 'Oops, entry did not update.' }
        format.json { render json: @admin_progress_entry.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy

    @admin.progress_entry.destroy!
    respond_to do |format|
      format.html { redirect_to admin_progress_tracks_path(@progress_track), notice: 'Progress Entry was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

private

    def set_admin_progress_entry
      @admin_progress_entry = Admin::ProgressEntry.find(params.expect(:id))
    end

    def set_progress_track
      @progress_track = Admin::ProgressTrack.find(params[:progress_track_id])
    end


    def admin_progress_entry_params
      params.expect(admin_progress_entry: [ :notes, :metrics, :thumb, :comparison ])
    end
end
