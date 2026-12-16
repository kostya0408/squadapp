class CreateAdmins < ActiveRecord::Migration[8.1]
  def change
    create_table :admins do |t|
      t.references :user, null: false, foreign_key: {to_table: :user}

      t.timestamps
    end
  end
end
