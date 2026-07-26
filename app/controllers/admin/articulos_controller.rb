module Admin
  class ArticulosController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_admin!
    before_action :set_articulo, only: [:edit, :update, :destroy]

    def index
      @articulos = Articulo.all
    end

    def edit
      # Renderiza la vista de edición normal o puedes apuntar a la tuya
      render "articulos/edit"
    end

    def update
      if @articulo.update(articulo_params)
        redirect_to admin_articulos_path, notice: "Artículo actualizado correctamente."
      else
        render "articulos/edit", status: :unprocessable_entity
      end
    end

    def destroy
      @articulo.destroy
      redirect_to admin_articulos_path, notice: "Artículo eliminado correctamente."
    end

    private

    def set_articulo
      @articulo = Articulo.find(params[:id])
    end

    def articulo_params
      # Asegúrate de incluir aquí exactamente los campos que permites en tu app (ej. precio, marca, modelo, etc.)
      params.require(:articulo).permit(:precio) 
    end

    def ensure_admin!
      unless current_user&.admin?
        redirect_to root_path, alert: "Acceso denegado. No eres administrador."
      end
    end
  end
end