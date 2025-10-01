Rails.application.routes.draw do
  root "companies#index"
  resources :companies do
    member do
      post :check
      patch :toggle_favourite
    end
  end
end
