Rails.application.routes.draw do
  root "cookings#index"
  devise_for :users

  resources :cookings, only: %i[index show new create edit update destroy]
  resources :genres, only: %i[new create]
end