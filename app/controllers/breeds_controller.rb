class BreedsController < ApplicationController
 def index
  @categories = Category.all
  @breeds = Breed.all

  if params[:category].present?
    @breeds = @breeds.where(category_id: params[:category])
  end

  if params[:search].present?
    @breeds = @breeds.where("name LIKE ?", "%#{params[:search]}%")
  end

  @breeds = @breeds.page(params[:page]).per(12)
end
  def show
    @breed = Breed.find(params[:id])
  end
end