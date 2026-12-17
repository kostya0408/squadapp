class ProjectController < ApplicationController
   include AdminAuth
   layout "auth"
   def index
    @projects = Project.all
  end

  def show
    @project = Project.find params[:id]
    
  end
  def update
    @project = Project.find params[:id]
    @project.update project_params params
    if @project.save 
      redirect_to project_item_path params[:id]
    else 
      render :show, status: :unprocessable_entity
    end
  end

  def project_params(params)
  params.require(:project).permit(
    :name,
    :description,
    :stack,
    :status_id,
    :github_link,
    :demo_link
  )
end

def new
  @project = Project.new 
end

def create
  @project = Project.create project_params params
  if @project.save 
    redirect_to project_item_path @project.id
  else
    render :new, status: :unprocessable_entity
  end  
end  

def delete
  @project = Project.find params[:id]
  if @project.delete
    redirect_to project_index_path
  else
    render :show, status: :not_found
  end
end    
end
