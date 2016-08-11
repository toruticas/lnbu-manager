Rails.application.routes.draw do
  root 'participants#index'

  get 'privacy' => 'pages#privacy'
  get 'contact' => 'pages#contact'
  post 'notice' => 'pages#create_notice'
  delete 'notice' => 'pages#notice'

  resources :participants do
    member do
      get 'statistics'
    end
    resources :percussionists do
      collection do
        get 'list'
      end
    end
  end

  devise_for :users, :skip => [:registerable], controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations',
    passwords: "users/passwords",
    confirmations: "users/confirmations"
  }

  as :user do
    get "/login" => "users/sessions#new"
    delete "/logout" => "users/sessions#destroy"
    get "/profile" => "users/registrations#edit"
  end
  mount RailsAdmin::Engine => '/admin', as: 'rails_admin'
end
