class RenameProjectStatus < ActiveRecord::Migration[8.1]
  def change
    change_column_null :projects, :status_id, true
  end
end
