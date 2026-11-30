class CreateAdminProgressTracks < ActiveRecord::Migration[8.1]
  def change
    create_table :admin_progress_tracks do |t|
      t.string :title
      t.string :category
      t.text :description

      t.timestamps
    end
  end
end
