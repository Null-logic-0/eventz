Rails.application.routes.draw do
  resources :categories

  resources :users
  root "events#index"
  get "events/filter/:filter" => "events#index", as: :filtered_events

  # get "events" => "events#index"
  # get "events/new" => "events#new", as: "new_event"
  #
  # get "events/:id" => "events#show", as: "event"
  # get "events/:id/edit" => "events#edit", as: "edit_event"
  # patch "events/:id" => "events#update", as: "update_event"

  resources :events do
    resources :registrations
    resources :likes
  end

  resource :session, only: [ :new, :create, :destroy ]
  get "signing", to: "sessions#new"
  resources :users
  get "signup", to: "users#new"
end
