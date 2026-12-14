class PagesController < ApplicationController
  def index
  end

  def about
  end

  def contacts
  end

  def events
    @calls = Call.all
  end

  def gallery
  end

  def patreon
  end

  def projects
  end
end
