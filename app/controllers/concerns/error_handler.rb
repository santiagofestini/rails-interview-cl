module ErrorHandler
  private
  def self.included(base)
    base.class_eval do
      rescue_from ActionController::UnknownFormat, with: :raise_not_found
      rescue_from ActiveRecord::RecordInvalid, with: :render_unprocessable_entity
      rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
    end
  end

  def raise_not_found
    raise ActionController::RoutingError.new("Not supported format")
  end

  def render_unprocessable_entity(exception)
    render json: { errors: exception.record.errors.full_messages }, status: :unprocessable_entity
  end

  def render_not_found(exception)
    render json: { errors: exception.message }, status: :not_found
  end
end
