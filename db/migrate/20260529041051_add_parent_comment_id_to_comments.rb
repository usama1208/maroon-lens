class AddParentCommentIdToComments < ActiveRecord::Migration[8.0]
  def change
    add_column :comments, :parent_comment_id, :integer
  end
end
