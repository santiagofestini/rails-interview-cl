class ApplicationInteractor
  include ActionView::RecordIdentifier
  attr_reader :arguments

  def initialize(arguments)
    @arguments = arguments
  end

  def method_missing(method_name, *args, **kwargs)
    if @arguments.key? method_name
      @arguments[method_name]
    else
      super
    end
  end

  def respond_to_missing?(method_name, include_private = false)
    @arguments.key?(method_name) || super
  end
end
