module Admin
  class BuildingsController < BaseController
    before_action :set_building, only: %i[show edit update destroy]
    before_action :load_form_collections, only: %i[new create edit update]

    def index
      @buildings = Building.includes(:comuna, :amenities).order(:name)
    end

    def show
    end

    def new
      @building = Building.new
    end

    def create
      @building = Building.new(building_params)

      if @building.save
        redirect_to admin_buildings_path, notice: "Edificio creado correctamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @building.update(building_params)
        redirect_to admin_buildings_path, notice: "Edificio actualizado."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @building.destroy!
      redirect_to admin_buildings_path, notice: "Edificio y sus departamentos eliminados."
    end

    private

    def set_building
      @building = Building.find(params[:id])
    end

    def load_form_collections
      @comunas = Comuna.order(:name)
      @amenities = Amenity.order(:name)
    end

    def building_params
      params.require(:building).permit(:name, :address, :comuna_id, amenity_ids: [])
    end
  end
end
