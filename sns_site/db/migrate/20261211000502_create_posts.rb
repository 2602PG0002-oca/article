class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.integer :user_id, null: false
      t.string :title, null: false
      t.text :comment

      t.timestamps
    end

    add_index :posts, :user_id
  end
end