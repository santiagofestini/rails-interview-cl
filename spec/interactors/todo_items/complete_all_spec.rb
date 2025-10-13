require "rails_helper"

RSpec.describe TodoItems::CompleteAll do
  let(:call_interactor) { described_class.with(todo_list: todo_list) }
  let(:todo_list) { create(:todo_list) }
  let!(:incomplete_items) { create_list(:todo_item, 3, todo_list: todo_list, completed: false) }
  let!(:completed_items) { create_list(:todo_item, 2, todo_list: todo_list, completed: true) }

  before do
    allow(Turbo::StreamsChannel).to receive(:broadcast_replace_to)
    allow_any_instance_of(described_class).to receive(:sleep)
  end

  describe ".with" do
    it "marks all incomplete items as completed" do
      call_interactor

      incomplete_items.each do |item|
        expect(item.reload.completed).to be true
      end
    end

    it "does not modify already completed items" do
      call_interactor

      completed_items.each do |item|
        expect(item.reload.completed).to be true
      end
    end

    it "broadcasts loading state" do
      call_interactor

      expect(Turbo::StreamsChannel).to have_received(:broadcast_replace_to).with(
        "todo_list_#{todo_list.id}",
        hash_including(
          target: "complete_all_button",
          partial: "todo_lists/complete_all_button"
        )
      ).at_least(:once)
    end

    it "broadcasts each item update" do
      call_interactor

      incomplete_items.each do |item|
        expect(Turbo::StreamsChannel).to have_received(:broadcast_replace_to).with(
          "todo_list_#{todo_list.id}",
          hash_including(
            target: "todo_item_#{item.id}",
            partial: "todo_lists/todo_item"
          )
        )
      end
    end

    it "broadcasts final state" do
      call_interactor

      expect(Turbo::StreamsChannel).to have_received(:broadcast_replace_to).with(
        "todo_list_#{todo_list.id}",
        hash_including(
          target: "complete_all_button",
          partial: "todo_lists/complete_all_button"
        )
      ).at_least(:twice)
    end

    it "sleeps between each item update" do
      expect_any_instance_of(described_class).to receive(:sleep).with(0.5).exactly(3).times
      call_interactor
    end
  end

  context "when todo list has no incomplete items" do
    let!(:incomplete_items) { [] }

    it "does not update any items" do
      expect { call_interactor }.not_to(change { TodoItem.where(completed: true).count })
    end

    it "still broadcasts loading and final state" do
      call_interactor

      expect(Turbo::StreamsChannel).to have_received(:broadcast_replace_to).twice
    end
  end
end
