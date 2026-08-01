class Articulo < ApplicationRecord
  belongs_to :user
  has_many_attached :imagenes
  has_many :calificaciones, dependent: :destroy

  def promedio_calificaciones
    calificaciones.average(:puntuacion).to_f.round(1)
  end

  def self.search(params)
    resultados = all
    
    if params[:query].present?
      resultados = resultados.where('marca ILIKE :q OR modelo ILIKE :q OR contenido ILIKE :q', q: "%#{params[:query]}%")
    end
    
    if params[:precio_max].present?
      resultados = resultados.where('precio <= ?', params[:precio_max].to_f)
    end
    
    if params[:año_min].present?
      resultados = resultados.where('año >= ?', params[:año_min].to_i)
    end
    
    resultados
  end

  validates :marca, :modelo, :precio, :año, presence: true
end