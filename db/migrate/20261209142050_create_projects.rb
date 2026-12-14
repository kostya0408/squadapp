class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name, null: false
      t.string :description
      t.json :stack, default: [], null: false
      t.string :github_link
      t.string :demo_link
      t.references :status, null: false, foreign_key: {to_table: :project_statuses}

      t.timestamps
    end
  end
end
