Rails.application.routes.draw do
  get "pages/about"
  root "breeds#index"
  resources :breeds
  get "about", to: "pages#about"
end