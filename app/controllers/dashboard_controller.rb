class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @mis_articulos = current_user.articulos.order(created_at: :desc)
  end
end