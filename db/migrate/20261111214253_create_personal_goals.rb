class CreatePersonalGoals < ActiveRecord::Migration[8.1]
  def change
    create_table :personal_goals do |t|
      t.string :name
      t.references :user, foreign_key: true
      t.string :category

      t.timestamps
    end
    add_index :personal_goals, [:user_id, :created_at]
  end
end
