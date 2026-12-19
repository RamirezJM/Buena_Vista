module Admin
  class ComunasController < BaseController
    before_action :set_comuna, only: %i[show edit update destroy]

    def index
      @comunas = Comuna.order(:name)
    end

    def show
    end

    def new
      @comuna = Comuna.new
    end

    def create
      @comuna = Comuna.new(comuna_params)

      if @comuna.save
        redirect_to admin_comunas_path, notice: "Comuna creada correctamente."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @comuna.update(comuna_params)
        redirect_to admin_comunas_path, notice: "Comuna actualizada."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      if @comuna.destroy
        redirect_to admin_comunas_path, notice: "Comuna eliminada."
      else
        redirect_to admin_comunas_path, alert: @comuna.errors.full_messages.to_sentence
      end
    end

    private

    def set_comuna
      @comuna = Comuna.find(params[:id])
    end

    def comuna_params
      params.require(:comuna).permit(:name)
    end
  end
end
