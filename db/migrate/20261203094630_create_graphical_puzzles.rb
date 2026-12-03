class CreateGraphicalPuzzles < ActiveRecord::Migration[8.1]
  def change
    create_table :graphical_puzzles do |t|
      t.references :author, null: false, foreign_key: { to_table: :users }
      t.json :definition, null: false
      t.datetime :published_at, index: true
      t.timestamps
    end
  end
end
