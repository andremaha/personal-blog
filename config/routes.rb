Rails.application.routes.draw do
  root "posts#index"

  get "feed", to: "feeds#show", defaults: { format: :rss }
  get "sitemap.xml", to: "sitemaps#show", defaults: { format: :xml }, as: :sitemap

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get "up" => "rails/health#show", as: :rails_health_check

  namespace :admin do
    resources :posts, param: :slug, except: :show
    resource :site, only: %i[edit update]
  end

  get "/:slug", to: "posts#show", as: :post
end
