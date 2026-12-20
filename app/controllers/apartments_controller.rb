class ApartmentsController < ApplicationController
  def index
    @apartments = Apartment.status_available
                           .includes(building: %i[comuna amenities])
                           .with_attached_images
                           .order(created_at: :desc)

    @apartments = @apartments.where(operation_type: params[:operation_type]) if params[:operation_type].present?
    @apartments = @apartments.joins(:building).where(buildings: { comuna_id: params[:comuna_id] }) if params[:comuna_id].present?
    @comunas = Comuna.order(:name)
  end

  def show
    @apartment = Apartment.status_available
                          .includes(building: %i[comuna amenities])
                          .with_attached_images
                          .find(params[:id])
  end
end
