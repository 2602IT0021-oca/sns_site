class FavoritesController < ApplicationController
  before_action :require_login

  def index
    @favorites = current_user.favorites.includes(post: :user)
  end

  def create
    @post = Post.find(params[:post_id])

    current_user.favorites.find_or_create_by!(post: @post)

    redirect_back fallback_location: posts_path,
                  notice: "お気に入りに登録しました。"
  end

  def destroy
    @favorite = current_user.favorites.find(params[:id])
    @favorite.destroy

    redirect_back fallback_location: posts_path,
                  notice: "お気に入りを解除しました。",
                  status: :see_other
  end
end