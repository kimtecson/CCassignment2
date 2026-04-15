Rails.application.routes.draw do
  root "dashboard#index"
  get 'dashboard/index'
  get 'registrations/new'
  get 'registrations/create'
  get 'sessions/new'
  get 'sessions/create'
  get 'sessions/destroy'
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  get    "/login",    to: "sessions#new"
  post   "/login",    to: "sessions#create"
  delete "/logout",   to: "sessions#destroy",  as: :logout

  get    "/register", to: "registrations#new"
  post   "/register", to: "registrations#create"
  get "/songs", to: "songs#index", as: :songs
  get    "/songs/new",   to: "songs#new",          as: :new_song
  post   "/songs",       to: "songs#create"
  get    "/songs/:id",   to: "songs#show",         as: :song
  delete "/songs/:id",   to: "songs#destroy"
end
