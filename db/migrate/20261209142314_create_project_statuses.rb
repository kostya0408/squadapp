class CreateProjectStatuses < ActiveRecord::Migration[8.1]
  def change
    create_table :project_statuses do |t|
      t.string :name, null: false

      t.timestamps
    end
  end
end
