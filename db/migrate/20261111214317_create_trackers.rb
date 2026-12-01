class CreateTrackers < ActiveRecord::Migration[8.1]
  def change
    create_table :trackers do |t|
      t.references :personal_goal, foreign_key: true

      t.integer :measure


      t.timestamps
    end

  end
end
