class PropertiesController < ApplicationController
  def index
    render json: Property.includes(:units).all.as_json(include: :units)
  end

  def show
    render json: Property.includes(:units).find(params[:id]).as_json(include: :units)
  end
end
