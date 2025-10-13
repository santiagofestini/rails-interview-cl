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
end
