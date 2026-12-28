class AttendanceController < ApplicationController
  include AdminAuth
  layout "auth"

  skip_before_action :require_admin, only: %i[create destroy]
  allow_unauthenticated_access only: %i[create destroy]
  before_action :set_call

  def create
    existing_attendance = @call.attendances.find_by(id: session_attendance_ids)
    if existing_attendance
      redirect_to events_path, notice: "Ви вже записані на цю подію.", status: :see_other
      return
    end

    @attendance = @call.attendances.build(attendance_params)

    if @attendance.save
      session[:attendance_ids] = (session_attendance_ids + [@attendance.id]).uniq
      redirect_to events_path, notice: "Ви записалися на подію «#{@call.name}».", status: :see_other
    else
      redirect_to events_path, alert: "Не вдалося записатися. Перевірте ім’я та email.", status: :see_other
    end
  end

  def destroy
    attendance = @call.attendances.find(params[:id])
    is_admin = Current.user&.admin.present?

    unless is_admin || session_attendance_ids.include?(attendance.id)
      return head :forbidden
    end

    attendance.destroy
    session[:attendance_ids] = session_attendance_ids - [attendance.id]
    destination = is_admin ? call_item_path(@call) : events_path
    redirect_to destination, notice: "Запис учасника видалено.", status: :see_other
  end

  private

  def set_call
    @call = Call.find(params[:call_id])
  end

  def attendance_params
    params.require(:attendance).permit(:name, :email)
  end

  def session_attendance_ids
    Array(session[:attendance_ids]).filter_map(&:to_i)
  end
end
