Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  get "mypage", to: "mypages#show", as: :mypage
  get "mypage/edit", to: "mypages#edit", as: :edit_mypage
  patch "mypage", to: "mypages#update"

  resources :posts
  resources :favorites, only: [:index, :create, :destroy]
end