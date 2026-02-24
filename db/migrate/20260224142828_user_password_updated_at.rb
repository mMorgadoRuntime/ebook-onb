class UserPasswordUpdatedAt < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :password_updated_at, :datetime
  end
end
