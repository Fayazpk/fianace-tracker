Rails.application.routes.draw do
  get "transactions/index"
  get "transactions/new"
  get "transactions/create"
  get "raw_materials/index"
  get "raw_materials/new"
  get "raw_materials/create"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  resources :transactions, only: [:index, :new, :create]
resources :raw_materials , only: [:index, :new, :create, :edit] 
end
