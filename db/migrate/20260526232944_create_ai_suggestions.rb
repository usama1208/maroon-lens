class CreateAiSuggestions < ActiveRecord::Migration[8.0]
  def change
    create_table :ai_suggestions do |t|
      t.integer :photo_id
      t.integer :user_id
      t.string :suggestion_type
      t.string :tone
      t.text :response

      t.timestamps
    end
  end
end
