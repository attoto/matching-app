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

  # ユーザー検索・詳細
  get "/users", to: "users#index"
  get "/users/:id", to: "users#show", as: :user

  # 自分のプロフィール
  get "/profile", to: "profiles#show"
  get "/profile/edit", to: "profiles#edit"
  patch "/profile", to: "profiles#update"

  # いいね
  resources :likes, only: [ :create, :destroy ]

  # マッチング一覧
  get "/matches", to: "matches#index", as: :matches

  # メッセージ
  get "/matches/:user_id/messages",
      to: "messages#index",
      as: :user_messages

  post "/matches/:user_id/messages",
       to: "messages#create"

  # ヘルスチェック
  get "up" => "rails/health#show", as: :rails_health_check
end
