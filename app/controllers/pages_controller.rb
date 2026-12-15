class PagesController < ApplicationController
  def index
  end

  def about
  end

  def contacts
    @request = Request.new
  end

  def events
    @calls = Call.all
  end

  def gallery
    @cards = PhotoCard.all
  end

  def patreon
  end

  def projects
    @projects = Project.all
  end
end
