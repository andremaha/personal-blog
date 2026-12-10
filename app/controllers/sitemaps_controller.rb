class SitemapsController < ApplicationController
  def show
    @posts = Post.published
    respond_to { |format| format.xml }
  end
end
