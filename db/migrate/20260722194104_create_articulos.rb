class CreateArticulos < ActiveRecord::Migration[8.1]
  def change
    create_table :articulos do |t|
      t.string :titulo
      t.text :contenido

      t.timestamps
    end
  end
end
