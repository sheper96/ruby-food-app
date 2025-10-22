Rails.application.routes.draw do
  resources :restaurants do
    resources :menu_items, shallow: true 
  end
  resources :orders do
    resources :order_items, only: [:index, :new] 
  end
  get "/signup", to: "users#new"
  post "/signup", to: "users#create"
  get '/login', to: 'sessions#new'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy' , as: 'logout'
  resource :cart, only: [:show] do
  post "add_item", to: "carts#add_item"
  delete "remove_item/:id", to: "carts#remove_item", as: "remove_item"
  patch 'update_item/:id', to: 'carts#update_item', as: 'update_item'
  post "checkout", to: "carts#checkout", as: "checkout"
end
  root 'restaurants#index'
end
