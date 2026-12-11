Rails.application.routes.draw do
  root "homes#top"
  devise_for :users
  get "mypage", to: "mypages#show", as: :mypage
end