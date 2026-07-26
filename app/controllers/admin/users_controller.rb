module Admin
  class UsersController < ApplicationController
    before_action :authenticate_user!
    before_action :ensure_admin!
    before_action :set_user, only: [:edit, :update, :destroy]

    def index
      @users = User.all
    end

    def new
      @user = User.new
    end

    def create
      @user = User.new(user_params)
      if @user.save
        redirect_to admin_users_path, notice: "Usuario creado exitosamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      # Si el campo de contraseña está vacío, evitamos que se sobrescriba con blanco
      if user_params[:password].blank?
        @user.email = user_params[:email] if user_params[:email].present?
        @user.nombre = user_params[:nombre] if user_params[:nombre].present?
        @user.admin = user_params[:admin] if user_params.key?(:admin)
        success = @user.save(validate: false) # Omitimos validaciones de contraseña si no se cambia
      else
        success = @user.update(user_params)
      end

      if success
        redirect_to admin_users_path, notice: "Usuario actualizado exitosamente."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @user.destroy
      redirect_to admin_users_path, notice: "Usuario eliminado correctamente."
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:nombre, :email, :password, :password_confirmation, :admin)
    end

    def ensure_admin!
      unless current_user&.admin?
        redirect_to root_path, alert: "Acceso denegado. No eres administrador."
      end
    end

    def ensure_admin!
      unless current_user&.admin?
        redirect_to root_path, alert: "Acceso denegado. No eres administrador."
      end
    end
  end
end