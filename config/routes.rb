Rails.application.routes.draw do
 
  root "pages#index"
  get "about", to: "pages#about"
  get "contacts", to: "pages#contacts"
  get "events", to: "pages#events"
  get "gallery", to: "pages#gallery"
  get "patreon", to: "pages#patreon"
  get "projects", to: "pages#projects"

  get "request", to: "request#index"
  get "call", to: "call#index", as: "call_index"
  get "call/new", to: "call#new", as: "call_create"
  get "call/:id", to: "call#show", as: "call_item"
  patch "call/:id", to: "call#update"
  
  post "call", to: "call#create"
  delete "call/:id", to: "call#delete"


end