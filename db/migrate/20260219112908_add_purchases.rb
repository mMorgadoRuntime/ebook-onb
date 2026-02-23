class AddPurchases < ActiveRecord::Migration[8.1]
  def change
    create_table :purchases do |t|
      t.decimal :price, precision: 10, scale: 2
      t.string :status, default: 'pending'

      t.references :user, null: false, foreign_key: true
      t.references :ebook, null: false, foreign_key: true

      t.timestamps
    end
  end
end
