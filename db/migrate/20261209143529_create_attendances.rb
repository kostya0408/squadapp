class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.references :call, null: false, foreign_key: {to_table: :calls}

      t.timestamps
    end
  end
end
