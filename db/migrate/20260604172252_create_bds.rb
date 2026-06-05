class CreateBds < ActiveRecord::Migration[8.1]
  def change
    create_table :bds do |t|
      t.string :title
      t.string :series
      t.integer :volume
      t.integer :year
      t.string :publisher
      t.string :writer
      t.string :illustrator
      t.text :condition
      t.text :edition_info
      t.decimal :estimated_price
      t.string :cover_url
      t.datetime :scraped_at

      t.timestamps
    end
  end
end
