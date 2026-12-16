class FixUserAdminRelation < ActiveRecord::Migration[8.1]
  def change
    remove_foreign_key :admins, column: :user_id
    add_foreign_key :admins, :users, column: :user_id
  end
end
