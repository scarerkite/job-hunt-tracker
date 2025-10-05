Rails.application.routes.draw do
  root "companies#index"
  resources :companies do
    member do
      post :check
      patch :toggle_favourite
      patch :toggle_hiring
      get :edit_notes
    end
  end
end
