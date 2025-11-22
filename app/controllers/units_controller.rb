class UnitsController < ApplicationController
  def show
    property = Property.find(params[:property_id])
    unit = property.units.find(params[:id])
    render json: unit
  end
end
