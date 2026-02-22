class CommentsController < ApplicationController
  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    if @comment.save
      redirect_to @post, notice: "コメントを投稿しました"
    else
      redirect_to @post, alert: "投稿に失敗しました"
    end
  end # createの終わり

  def destroy
    @comment = Comment.find(params[:id])
    @comment.destroy
    redirect_to @comment.post, notice: "コメントを削除しました", status: :see_other
  end
  
  private

  def comment_params
    params.require(:comment).permit(:content)
  end # comment_paramsの終わり
end # <--- これが足りませんでした！ classの終わり