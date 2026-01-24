Rails.application.routes.draw do
  devise_for :users, path: 'secure'
  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  resources :entries
  root "entries#index"
  get 'about', to: 'pages#about'
end
