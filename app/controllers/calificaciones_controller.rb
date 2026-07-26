class CalificacionesController < ApplicationController
  before_action :authenticate_user!

  def create
    @articulo = Articulo.find(params[:articulo_id])
    @calificacion = @articulo.calificaciones.build(calificacion_params)
    @calificacion.user = current_user

    if @calificacion.save
      redirect_to @articulo, notice: "Calificación guardada correctamente."
    else
      redirect_to @articulo, alert: "Error al guardar: #{@calificacion.errors.full_messages.to_sentence}"
    end
  end

  private

  def calificacion_params
    params.require(:calificacion).permit(:puntuacion, :comentario)
  end
end