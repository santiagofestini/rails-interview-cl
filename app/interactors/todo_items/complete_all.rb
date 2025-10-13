class TodoItems::CompleteAll < ApplicationInteractor
  def self.with(todo_list:)
    new(todo_list: todo_list).execute
  end

  def execute
    broadcast_loading_state
    complete_items_progressively
    broadcast_final_state
  end

  private

  def broadcast_loading_state
    broadcast_button_update(loading: true)
  end

  def complete_items_progressively
    incomplete_items.each do |item|
      sleep 0.5
      item.update!(completed: true)
      broadcast_item_update(item)
    end
  end

  def broadcast_final_state
    broadcast_button_update(loading: false)
  end

  def broadcast_button_update(loading:)
    Turbo::StreamsChannel.broadcast_replace_to(
      channel_name,
      target: "complete_all_button",
      partial: "todo_lists/complete_all_button",
      locals: { todo_list: todo_list.reload, loading: loading }
    )
  end

  def broadcast_item_update(item)
    Turbo::StreamsChannel.broadcast_replace_to(
      channel_name,
      target: dom_id(item),
      partial: "todo_lists/todo_item",
      locals: { item: item }
    )
  end

  def incomplete_items
    @incomplete_items ||= todo_list.todo_items.where(completed: false)
  end

  def channel_name
    "todo_list_#{todo_list.id}"
  end
end
