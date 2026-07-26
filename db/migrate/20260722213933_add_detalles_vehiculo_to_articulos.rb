class AddDetallesVehiculoToArticulos < ActiveRecord::Migration[8.1]
  def change
    add_column :articulos, :precio, :decimal
    add_column :articulos, :año, :integer
    add_column :articulos, :kilometraje, :integer
    add_column :articulos, :marca, :string
    add_column :articulos, :modelo, :string
  end
end
