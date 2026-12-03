class AllowPuzzlesWithoutLegacyAuthor < ActiveRecord::Migration[8.1]
  def change
    change_column_null :graphical_puzzles, :author_id, true
  end
end
