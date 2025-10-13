module Api
  class TodoListsController < ApiController
    def index
      @todo_lists = TodoList.all

      respond_to :json
    end
  end
end
