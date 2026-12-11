class CreateCookings < ActiveRecord::Migration[8.1]
  def change
    create_table :cookings do |t|
      t.integer :user_id, null: false
      t.string :title, null: false
      t.text :content
      t.integer :genre_id, null: false

      t.timestamps
    end

    add_index :cookings, :user_id
    add_index :cookings, :genre_id
  end
end