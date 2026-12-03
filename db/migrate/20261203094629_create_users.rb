class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email, null: false, index: { unique: true }
      t.string :password_digest, null: false
      t.string :role, null: false, default: "student"
      t.check_constraint "role IN ('admin', 'student')", name: "users_valid_role"
      t.timestamps
    end
  end
end
