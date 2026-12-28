class CallController < ApplicationController
  include AdminAuth
  layout "auth"
  def index
    @calls = Call.all
  end

  def show
    @call = Call.find params[:id]
    @attendance = Attendance.new
  end
  def update
    @call = Call.find params[:id]
    @call.update call_params params
    if @call.save 
      redirect_to call_item_path params[:id]
    else 
      render :show, status: :unprocessable_entity
    end
  end

  def call_params(params)
  params.require(:call).permit(
    :name,
    :detail,
    :call_type,
    :summary,
    :link,
    :starts_at
  )
end

def new
  @call = Call.new 
end

def create
  @call = Call.create call_params params
  if @call.save 
    redirect_to call_item_path @call.id
  else
    render :new, status: :unprocessable_entity
  end  
end  

def delete
  @call = Call.find params[:id]
  if @call.delete
    redirect_to call_index_path
  else
    render :show, status: :not_found
  end
end    


end
