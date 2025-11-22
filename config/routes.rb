Rails.application.routes.draw do
  resources :properties, only: [:index, :show] do
    resources :units, only: [:show]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
