class TodoListsController < ApplicationController
  def index
    @todo_lists = TodoList.all

    respond_to :html
  end

  def new
    @todo_list = TodoList.new

    respond_to :html
  end

  def show
    @todo_list = TodoList.find(params[:id])

    respond_to :html
  end

  def complete_all
    @todo_list = TodoList.find(params[:id])
    TodoItems::CompleteAll.with(todo_list: @todo_list)
    head :ok
  end
end
