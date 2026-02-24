Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  root "ebooks#index"

  get "user/edit_password" => "users#edit_password", as: :edit_password
  patch "user/edit_password" => "users#change_password", as: :change_password

  resources :ebooks, only: [ :index, :show, :create, :update, :new ]
  resource :user, only: [ :create, :new, :edit, :update, :destroy ]
  resources :purchases, only: [ :create ]

  get "login" => "sessions#new", as: :login
  post "login" => "sessions#create"
  get "logout" => "sessions#destroy", as: :logout

  get "download/:id" => "ebooks#download", as: :download_ebook
end
