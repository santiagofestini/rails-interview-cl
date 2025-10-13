class ApplicationController < ActionController::Base
  rescue_from ActionController::UnknownFormat, with: :raise_not_found
  rescue_from ActiveRecord::RecordInvalid, with: :render_unprocessable_entity

  def raise_not_found
    raise ActionController::RoutingError.new("Not supported format")
  end

  def render_unprocessable_entity
    render status: :unprocessable_entity, message: "Unprocessable Entity"
  end
end
