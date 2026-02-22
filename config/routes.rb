Rails.application.routes.draw do
  resources :posts do
    # 投稿(posts)の中にコメント(comments)を入れ子にします
    resources :comments, only: [:create, :destroy]
  end
  root "posts#index"
end