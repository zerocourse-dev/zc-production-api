Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    post "auth/signup", to: "auth#signup"
    post "auth/login",  to: "auth#login"

    namespace :v1 do
      resources :books, only: [ :index, :show, :create ]
    end

    namespace :v2 do
      resources :books, only: [ :index, :show ]
    end
  end
end
