class AddUserToArticulos < ActiveRecord::Migration[8.1]
  def change
    add_reference :articulos, :user, null: false, foreign_key: true
  end
end
