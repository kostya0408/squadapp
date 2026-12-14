class CreateCalls < ActiveRecord::Migration[8.1]
  def change
    create_table :calls do |t|
      t.string :name, null: false
      t.string :detail
      t.string :type, null: false
      t.string :summary
      t.string :link
      t.datetime :starts_at, null: false

      t.timestamps
    end
  end
end
