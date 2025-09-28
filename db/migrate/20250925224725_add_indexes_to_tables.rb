class AddIndexesToTables < ActiveRecord::Migration[8.0]
  def change
    change_table :articles do |t|
      t.index :author_id
      t.index :upvotes
    end
    add_index :comments, :article_id
  end
end
