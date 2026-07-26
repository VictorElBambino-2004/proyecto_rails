module Admin
  class CalificacionesController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_admin!

    def index
      @calificaciones = Calificacion.includes(:user, :articulo).all
    end

    def destroy
      @calificacion = Calificacion.find(params[:id])
      @calificacion.destroy
      redirect_to admin_calificaciones_path, notice: "Calificación eliminada correctamente."
    end

    private

    def ensure_admin!
      redirect_to root_path, alert: "Acceso denegado." unless current_user&.admin?
    end
  end
end