Rails.application.routes.draw do
  mount Rswag::Ui::Engine => "/api-docs"
  mount Rswag::Api::Engine => "/api-docs"

  namespace :api do
    resources :todo_lists, only: %i[index], path: :todolists do
      resources :todo_items, only: %i[index create update destroy], path: :todoitems
    end
  end

  resources :todo_lists, only: %i[index new show], path: :todolists do
    member do
      post :complete_all
    end
  end
end
