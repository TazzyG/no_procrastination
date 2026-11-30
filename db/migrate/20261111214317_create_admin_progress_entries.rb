class CreateAdminProgressEntries< ActiveRecord::Migration[8.1]
  def change
    create_table :admin_progress_entries do |t|
      t.references :progress_track, null: false, foreign_key: { to_table: :admin_progress_tracks }
      t.text :notes
      t.json :metrics



      t.timestamps
    end
  end
end
