Rails.application.routes.draw do
  root "posts#index"
  devise_for :users

  resources :mypages, only: %i[index show]
  resources :posts, only: %i[index show new create destroy]
end