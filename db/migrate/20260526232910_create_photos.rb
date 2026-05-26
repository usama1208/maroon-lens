class CreatePhotos < ActiveRecord::Migration[8.0]
  def change
    create_table :photos do |t|
      t.string :image_url
      t.text :caption
      t.string :location_name
      t.integer :user_id
      t.integer :theme_id

      t.timestamps
    end
  end
end
