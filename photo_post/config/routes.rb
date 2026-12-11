Rails.application.routes.draw do
  devise_for :users

  devise_scope :user do
    authenticated :user do
      root to: "mypages#show", as: :authenticated_root
    end
    unauthenticated do
      root to: "devise/sessions#new"
    end
  end

  resource :mypage, only: %i[show edit update]
  resources :posts, only: %i[index show new create destroy]
end