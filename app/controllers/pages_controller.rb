class PagesController < ApplicationController
  allow_unauthenticated_access only: :events

  def index
  end

  def about
  end

  def contacts
    @request = Request.new
  end

  def events
    @calls = Call.all
    attendance_ids = Array(session[:attendance_ids]).filter_map(&:to_i)
    @registered_attendances = Attendance.where(id: attendance_ids).index_by(&:call_id)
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
