module Api
  class ApiController < ActionController::API
    include ActionController::MimeResponds
    include ErrorHandler
  end
end
