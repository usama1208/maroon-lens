class CreateComments < ActiveRecord::Migration[8.0]
  def change
    create_table :comments do |t|
      t.text :body
      t.integer :user_id
      t.integer :photo_id

      t.timestamps
    end
  end
end
