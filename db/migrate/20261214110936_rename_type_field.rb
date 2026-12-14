class RenameTypeField < ActiveRecord::Migration[8.1]
  def change
    rename_column :calls, :type, :call_type
  end
end
