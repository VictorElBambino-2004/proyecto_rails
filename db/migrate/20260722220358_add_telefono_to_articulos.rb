class AddTelefonoToArticulos < ActiveRecord::Migration[8.1]
  def change
    add_column :articulos, :telefono, :string
  end
end
