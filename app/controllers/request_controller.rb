class RequestController < ApplicationController
   include AdminAuth
   layout "auth"
    def index
        @requests = Request.all
    end
    
    def show
        @request = Request.find params[:id]
     end

  def request_params(params)
  params.require(:request).permit(
    :name,
    :email,
    :message
    )
end

def new
  @request = Request.new 
end

def create
  @request = Request.create request_params params
end  

def delete
  @request = Request.find params[:id]
  if @request.delete
    redirect_to request_index_path
  else
    render :show, status: :not_found
  end
end    
end
