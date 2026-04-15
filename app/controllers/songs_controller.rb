class SongsController < ApplicationController
  before_action :require_login

  def index
    if params[:search].present?
      @songs = Song.search(params[:search])
    else
      @songs = Song.all_songs
    end
  end
end
