class CreateThemes < ActiveRecord::Migration[8.0]
  def change
    create_table :themes do |t|
      t.string :title
      t.text :description
      t.date :theme_date
      t.string :category

      t.timestamps
    end
  end
end
