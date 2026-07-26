class ArticulosController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_articulo, only: [:show, :edit, :update, :destroy, :marcar_vendido]
  before_action :authorize_user!, only: [:edit, :update, :destroy, :marcar_vendido]

  def index
    @articulos = Articulo.all.order(created_at: :desc)

    if params[:query].present?
      @articulos = @articulos.where("marca ILIKE ? OR modelo ILIKE ? OR contenido ILIKE ?", "%#{params[:query]}%", "%#{params[:query]}%", "%#{params[:query]}%")
    end

    if params[:precio_max].present?
      @articulos = @articulos.where("precio <= ?", params[:precio_max].to_d)
    end

    if params[:año_min].present?
      @articulos = @articulos.where("año >= ?", params[:año_min].to_i)
    end

    @pagy, @articulos = pagy(@articulos, items: 6)
  end

  def show
  end

  def new
    @articulo = current_user.articulos.build
  end

  def create
    @articulo = current_user.articulos.build(articulo_params)
    if @articulo.save
      redirect_to articulos_path, notice: "Vehículo publicado exitosamente."
    else
      flash.now[:alert] = "Por favor corrige los errores del formulario."
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    # Si el usuario seleccionó nuevas imágenes, las adjuntamos sin borrar las anteriores
    if params[:articulo][:imagenes].present?
      nuevas_imagenes = params[:articulo].delete(:imagenes)
      @articulo.imagenes.attach(nuevas_imagenes)
    end

    if @articulo.update(articulo_params)
      redirect_to @articulo, notice: "Artículo actualizado exitosamente."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @articulo.destroy
    redirect_to articulos_path, notice: "Vehículo eliminado correctamente."
  end

  def marcar_vendido
    @articulo.update(vendido: !@articulo.vendido?)
    redirect_to @articulo, notice: "Estado del artículo actualizado."
  end

  private

  def set_articulo
    @articulo = Articulo.find(params[:id])
  end

  def authorize_user!
    unless @articulo.user == current_user || (current_user.respond_to?(:admin?) && current_user.admin?)
      redirect_to articulos_path, alert: "No tienes permiso para realizar esta acción."
    end
  end

  def articulo_params
    params.require(:articulo).permit(:marca, :modelo, :precio, :año, :kilometraje, :contenido, :telefono, :vendido, imagenes: [])
  end
end