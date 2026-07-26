class Calificacion < ApplicationRecord
  belongs_to :articulo
  belongs_to :user

  validates :puntuacion, presence: true, inclusion: { in: 1..5 }
  validates :comentario, presence: true
end