class CreatePhotoCards < ActiveRecord::Migration[8.1]
  def change
    create_table :photo_cards do |t|
      t.string :name, null: false

      t.timestamps
    end
  end
end
