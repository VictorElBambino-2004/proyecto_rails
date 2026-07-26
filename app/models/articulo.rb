class Articulo < ApplicationRecord
  belongs_to :user
  has_many_attached :imagenes
  has_many :calificaciones, class_name: "Calificacion", dependent: :destroy

  validates :marca, :modelo, :precio, :año, presence: true
end