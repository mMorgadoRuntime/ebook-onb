class EbookStatistics < ActiveRecord::Migration[8.1]
  def change
    add_column :ebooks, :download_count, :integer, default: 0
    add_column :ebooks, :page_views, :integer, default: 0
  end
end
