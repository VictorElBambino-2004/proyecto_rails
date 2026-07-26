class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :articulos, dependent: :destroy
  has_many :calificacions, dependent: :destroy

  validates :nombre, presence: true, uniqueness: { case_sensitive: false }

  # Esto evita que Devise exija un email real/válido al autenticar o registrarse si quieres omitirlo,
  # o puedes permitir que el email se autogenere de forma interna si no lo usas.
  def email_required?
    false
  end

  def will_save_change_to_email?
    false
  end
end