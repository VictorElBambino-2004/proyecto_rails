class CreateCalificaciones < ActiveRecord::Migration[8.1]
  def change
    create_table :calificaciones do |t|
      t.integer :puntuacion
      t.text :comentario
      t.references :articulo, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
