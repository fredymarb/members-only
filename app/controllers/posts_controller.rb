class PostsController < ApplicationController
  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      flash[:success] = "Post created successfully"
      redirect_to posts_path
    else
      flash.now[:error] = "Failed to create post!"
      render new_post_path
    end
  end

  def index
    @post = Post.all
  end

  private

  def post_params
    params.expect(post: [ :title, :body ])
  end
end
