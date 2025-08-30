class CreateAuthorBooksJoinTable < ActiveRecord::Migration[8.0]
  def change
    create_table :authors_books, id: false do |t|
      t.bigint :author_id, null: false
      t.bigint :book_id, null: false
    end
    add_index :authors_books, [:author_id, :book_id], unique: true
    add_index :authors_books, :book_id
  end
end
