class ApartmentsController < ApplicationController
  before_action :set_apartment, only: %i[show edit update]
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

  def edit
  end

  def update
    if @apartment.update(apartment_params)
      redirect_to admin_apartment_path(@apartment), notice: "Departamento actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_apartment
    @apartment = Apartment.find(params[:id])
  end

  def apartment_params
    params.require(:apartment).permit(:title, :price, :building_id, images: [])
  end
end
