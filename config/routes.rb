Rails.application.routes.draw do
  root "companies#index"
  resources :companies do
    member do
      post :check
    end
  end
end
