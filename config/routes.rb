Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: "users/sessions"
  }
  get "/stop_stay_logged_in" => "users/sessions#stop_stay_logged_in", as: :stop_stay_logged_in
  resource :theme, only: [:update]
  patch "/sidebar", to: "themes#update_sidebar"

  post "/notifications/:id/dismiss" => "notifications#dismiss", as: :dismiss_notification
  get "up" => "rails/health#show", as: :rails_health_check

  get "/migrate_to_aiven" => "data_migration#migrate_to_aiven", as: :migrate_to_aiven
  get "/run_migration" => "data_migration#run", as: :run_migration

  root to: redirect("/users/sign_in")

  get "/dashboard" => "dashboard#index", as: :dashboard
  patch "/dashboard/dismiss_reminder" => "dashboard#dismiss_reminder", as: :dismiss_reminder_dashboard

  resources :digital_job_cards, only: [:index, :show, :new, :edit, :update, :create, :destroy] do
    member do
      get :print
    end
  end

  resources :jobs do
    member do
      patch :schedule
      patch :add_extra_day
      patch :close
      patch :update_status
      patch :update_job_type
      patch :update_assigned_to
      get :whatsapp
      get :schedule_whatsapp
      post :confirm_whatsapp
      get :add_extras
      post :create_extras
    end
    collection do
      get :bulk_whatsapp
      get :print_tomorrow
    end
    resources :purchase_orders, only: [:new, :create, :show, :edit, :update, :destroy] do
      member do
        get :print
      end
    end
    resources :claims
  end

  resources :planner_entries do
    collection do
      get :upcoming
      get :past
    end
    member do
      get :whatsapp
      post :confirm_whatsapp
    end
  end

  resources :suppliers
  resources :purchase_orders, only: [:index] do
    collection do
      get :export
    end
  end
  resources :clients do
    collection do
      get :import
      post :import_create
      delete :delete_all
    end
  end
  resources :retentions do
    collection do
      get :client_retentions
    end
  end
  resources :vehicles do
    collection do
      get :import
      post :import_create
    end
  end
  resources :inventory_items do
    collection do
      get :search
      get :import
      post :import_create
    end
  end

  get "/calendar" => "calendars#index", as: :calendar
  get "/calendar/previous" => "calendars#previous_date", as: :calendar_previous
  get "/calendar/next" => "calendars#next_date", as: :calendar_next

  # A person can pick up an extra role for themselves. Each role is its own
  # login, so the new one needs its own email and password.
  get "/account/roles/new" => "account/roles#new", as: :new_account_role
  post "/account/roles" => "account/roles#create", as: :account_roles
  delete "/account/roles/:id" => "account/roles#destroy", as: :account_role

  resources :reports, only: [:new, :create]
  resources :quotes do
    member do
      get :print
    end
  end
  resources :boqs do
    member do
      get :download
    end
  end

  namespace :admin do
    root to: "dashboard#index"
    resources :users
    resources :reports, only: [:index, :destroy]
    resource :settings, only: [:edit, :update]
    resources :notifications, only: [:index, :create, :destroy]
  end
end



