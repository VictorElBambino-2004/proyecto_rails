class Calificacion < ApplicationRecord
  belongs_to :articulo
  belongs_to :user

  validates :puntuacion, presence: true, inclusion: { in: 1..5 }
  validates :comentario, presence: true
  validates :user_id, uniqueness: { scope: :articulo_id, message: "ya calificó este artículo" }
  
  validate :no_calificar_propio_articulo

  private

  def no_calificar_propio_articulo
    if articulo && articulo.user_id == user_id
      errors.add(:base, "No puedes calificar tu propio artículo")
    end
  end
end