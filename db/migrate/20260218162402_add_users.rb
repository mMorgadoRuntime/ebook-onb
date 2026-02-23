class AddUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :username
      t.string :password_digest

      t.string :role # Buyer or seller
      t.boolean :enabled, default: true

      t.timestamps
    end
  end
end
