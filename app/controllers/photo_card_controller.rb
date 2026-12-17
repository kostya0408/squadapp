class PhotoCardController < ApplicationController
   include AdminAuth
   layout "auth"
   def index
    @cards = PhotoCard.all
  end

  def show
    @card = PhotoCard.find params[:id]
    
  end
  def update
    @card = PhotoCard.find params[:id]
    @card.update card_params params
    if @card.save 
      redirect_to photo_card_item_path params[:id]
    else 
      render :show, status: :unprocessable_entity
    end
  end

  def card_params(params)
  params.require(:photo_card).permit(
    :name,
    :photo
  )
end

def new
  @card = PhotoCard.new 
end

def create
  @card = PhotoCard.create card_params params
  if @card.save 
    redirect_to photo_card_item_path @card.id
  else
    render :new, status: :unprocessable_entity
  end  
end  

def delete
  @card = PhotoCard.find params[:id]
  if @card.delete
    redirect_to photo_card_index_path
  else
    render :show, status: :not_found
  end
end    
end
