class ApplicationController < ActionController::Base
  include ActionView::RecordIdentifier
  include ErrorHandler
end
