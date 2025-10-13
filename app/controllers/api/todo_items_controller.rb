module Api
  class TodoItemsController < ApiController
    def index
      @todo_items = todo_list.todo_items

      respond_to :json
    end

    def create
      @todo_item = todo_list.todo_items.create!(todo_item_params)

      respond_to :json
    end

    def update
      todo_item.update!(todo_item_params)
      todo_item

      respond_to :json
    end

    def destroy
      todo_item.destroy!

      head :no_content
    end

    private

    def todo_list
      @todo_list ||= TodoList.find(params[:todo_list_id])
    end

    def todo_item
      @todo_item ||= todo_list.todo_items.find(params[:id])
    end

    def todo_item_params
      params.permit(:description, :completed)
    end
  end
end
