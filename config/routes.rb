Rails.application.routes.draw do
  # トップページ
  root "home#index"

  # 新規登録
  get "/signup", to: "users#new"
  post "/signup", to: "users#create"

  # ログイン・ログアウト
  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # ヘルスチェック
  get "up" => "rails/health#show", as: :rails_health_check
end
