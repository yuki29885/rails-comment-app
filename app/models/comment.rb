# app/models/comment.rb

class Comment < ApplicationRecord
  belongs_to :post

  # ✅ この1行を追加：「content（内容）が空っぽ（presence）なのはダメ！」というルール
  validates :content, presence: true
end