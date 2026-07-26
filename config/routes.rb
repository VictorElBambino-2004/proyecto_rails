Rails.application.routes.draw do
  devise_for :users

  root "articulos#index"

  resources :articulos do
    member do
      patch :marcar_vendido
    end
    resources :calificaciones, only: [:create]
  end

  namespace :admin do
    resources :users
    resources :articulos, only: [:index, :edit, :update, :destroy]
    resources :ventas, only: [:index]
    resources :calificaciones, only: [:index, :destroy]
  end
end