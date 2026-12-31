module Admin
  class ApartmentsController < BaseController
    before_action :set_apartment, only: %i[show edit update destroy update_status]
    before_action :load_buildings, only: %i[new create edit update]

    def index
      @apartments = Apartment.includes(building: :comuna).with_attached_images.order(:id)
    end

    def show
    end

    def new
      @apartment = Apartment.new
      @buildings = Building.order(:name)
    end

    def create
      @apartment = Apartment.new(apartment_params)

      if @apartment.save
        redirect_to admin_apartments_path, notice: "Departamento creado correctamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @apartment.update(apartment_params)
        redirect_to admin_apartments_path, notice: "Departamento actualizado."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def update_status
      if @apartment.update(status_params)
        redirect_to admin_apartments_path, notice: "Estado del departamento actualizado."
      else
        redirect_to admin_apartments_path, alert: @apartment.errors.full_messages.to_sentence
      end
    end

    def destroy
      @apartment.destroy!
      redirect_to admin_apartments_path, notice: "Departamento eliminado."
    end

    private

    def set_apartment
      @apartment = Apartment.find(params[:id])
    end

    def load_buildings
      @buildings = Building.order(:name)
    end

    def apartment_params
      params.require(:apartment).permit(
        :building_id, :number, :operation_type, :status, :price, :bedrooms, :bathrooms,
        images: []
      )
    end

    def status_params
      params.require(:apartment).permit(:status)
    end
  end
end
