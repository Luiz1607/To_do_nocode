Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "tasks#index"

  resources :users, only: %i[new create]
  resource :session, only: %i[new create destroy]

  resources :tasks do
    patch :toggle_status, on: :member
  end
end
