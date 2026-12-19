module Admin
  class BaseController < ApplicationController
    before_action :authenticate_user!
    before_action :authorize_admin!, except: %i[index show]

    private

    def authorize_admin!
      return if current_user.admin?

      redirect_to admin_apartments_path, alert: "No tienes permisos para realizar esta acción."
    end
  end
end
