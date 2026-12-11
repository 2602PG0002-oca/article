Rails.application.routes.draw do
  root "homes#top"
  devise_for :users

  resource :mypage, only: %i[show edit update]

  resources :posts do
    resource :favorites, only: %i[create destroy]
  end

  resources :favorites
end