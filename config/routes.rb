Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
 
  root "pages#index", as: "root"
  get "about", to: "pages#about"
  get "contacts", to: "pages#contacts" 
  get "events", to: "pages#events"
  get "gallery", to: "pages#gallery"
  get "patreon", to: "pages#patreon"
  get "projects", to: "pages#projects"

  get "call", to: "call#index", as: "call_index"
  get "call/new", to: "call#new", as: "call_create"
  post "call/:call_id/attendances", to: "attendance#create", as: "call_attendances"
  delete "call/:call_id/attendances/:id", to: "attendance#destroy", as: "call_attendance"
  get "call/:id", to: "call#show", as: "call_item"
  patch "call/:id", to: "call#update"
  
  post "call", to: "call#create"
  delete "call/:id", to: "call#delete"


  get "project", to: "project#index", as: "project_index"
  get "project/new", to: "project#new", as: "project_create"
  get "project/:id", to: "project#show", as: "project_item"
  patch "project/:id", to: "project#update"

  post "project", to: "project#create"
  delete "project/:id", to: "project#delete"


  get "photo_card", to: "photo_card#index", as: "photo_card_index"
  get "photo_card/new", to: "photo_card#new", as: "photo_card_create"
  get "photo_card/:id", to: "photo_card#show", as: "photo_card_item"
  patch "photo_card/:id", to: "photo_card#update"
  
  post "photo_card", to: "photo_card#create"
  delete "photo_card/:id", to: "photo_card#delete"

  get "request", to: "request#index", as: "request_index"
  get "request/:id", to:"request#show", as: "request_item"
  post "contacts", to: "request#create", as: "create_request"
  delete "request/:id", to: "request#delete"
  
  get "sign_up", to: "auth#show", as: "register"
  post "sign_up", to: "auth#create"

  get "sign_in", to: "sessions#new", as: :sign_in


end
