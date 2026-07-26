module Admin
  class VentasController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_admin!

    def index
      @articulos_vendidos = Articulo.where(vendido: true).includes(:user)
    end

    private

    def ensure_admin!
      redirect_to root_path, alert: "Acceso denegado." unless current_user&.admin?
    end
  end
end