Rails.application.routes.draw do
  resource :session, only: %i[new create destroy]
  get "dashboard", to: "dashboard#show", as: :dashboard
  resources :employees
  resources :bills, only: %i[index new create]

  namespace :admin do
    resources :bills, only: %i[index update]
  end

  root "dashboard#show"
end
