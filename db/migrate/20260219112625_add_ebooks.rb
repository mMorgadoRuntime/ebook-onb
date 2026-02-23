class AddEbooks < ActiveRecord::Migration[8.1]
  def change
    create_table :ebooks do |t|
      t.string :title
      t.text :description
      t.string :author
      t.decimal :price, precision: 10, scale: 2
      t.string :file_url
      t.string :workflow_status, default: 'draft'

      t.references :owner, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
