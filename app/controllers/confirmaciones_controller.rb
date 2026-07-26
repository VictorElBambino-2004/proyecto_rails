class ConfirmacionesController < ApplicationController
  def show
    # Vista donde el usuario ingresa el código
  end

  def update
    if current_user.codigo_verificacion == params[:codigo].to_s.strip
      current_user.update(verificado: true, codigo_verificacion: nil)
      redirect_to articulos_path, notice: "¡Tu cuenta ha sido verificada con éxito!"
    else
      flash.now[:alert] = "Código incorrecto. Inténtalo de nuevo."
      render :show, status: :unprocessable_entity
    end
  end
end