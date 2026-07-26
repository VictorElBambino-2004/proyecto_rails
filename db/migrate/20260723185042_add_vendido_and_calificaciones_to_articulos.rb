class AddVendidoAndCalificacionesToArticulos < ActiveRecord::Migration[8.1]
  def change
    add_column :articulos, :vendido, :boolean
    add_column :articulos, :calificacion_producto, :integer
    add_column :articulos, :comentario_producto, :text
    add_column :articulos, :calificacion_vendedor, :integer
    add_column :articulos, :comentario_vendedor, :text
  end
end
