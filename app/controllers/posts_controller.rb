class PostsController < ApplicationController
  def index
    @posts = ["Post 1", "Post 2", "Post 3"]
  end
end