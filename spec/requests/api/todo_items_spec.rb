require "swagger_helper"

RSpec.describe Api::TodoItemsController, type: :request do
  path "/api/todolists/{todo_list_id}/todoitems" do
    parameter name: :todo_list_id, in: :path, type: :integer, description: "ID of the todo list"

    get "List all todo items for a todo list" do
      tags "Todo Items"
      description "Returns all todo items belonging to the specified todo list"
      produces "application/json"

      let(:todo_list) { create(:todo_list) }
      let(:todo_list_id) { todo_list.id }
      let!(:todo_items) { create_list(:todo_item, 3, todo_list: todo_list) }

      response 200, "Todo items returned" do
        schema type: :array, items: { "$ref" => "#/components/schemas/TodoItem" }

        it "returns the expected todo items" do
          submit_request(self.class.metadata)
          json_response = JSON.parse(response.body, symbolize_names: true)
          expected_ids = todo_items.map(&:id)
          actual_ids = json_response.map { |item| item[:id] }
          expect(actual_ids).to match_array(expected_ids)
        end

        include_examples "run test with swagger examples"
      end

      response 404, "Todo list not found" do
        let(:todo_list_id) { -1 }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end
    end

    post "Create a todo item" do
      tags "Todo Items"
      description "Creates a new todo item in the specified todo list"
      consumes "application/json"
      produces "application/json"

      parameter name: :todo_item_params, in: :body, schema: {
        type: :object,
        properties: {
          description: { type: :string },
          completed: { type: :boolean }
        },
        required: ["description"]
      }

      let(:todo_list) { create(:todo_list) }
      let(:todo_list_id) { todo_list.id }
      let(:todo_item_params) do
        {
          description: "Buy groceries",
          completed: false
        }
      end

      response 200, "Todo item created" do
        schema "$ref" => "#/components/schemas/TodoItem"

        it "creates a todo item with the correct attributes" do
          expect { submit_request(self.class.metadata) }.to change(TodoItem, :count).by(1)
          todo_item = TodoItem.last
          expect(todo_item.description).to eq("Buy groceries")
          expect(todo_item.completed).to eq(false)
          expect(todo_item.todo_list_id).to eq(todo_list.id)
        end

        include_examples "run test with swagger examples"
      end

      response 422, "Invalid attributes" do
        let(:todo_item_params) { { description: "" } }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end

      response 404, "Todo list not found" do
        let(:todo_list_id) { -1 }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end
    end
  end

  path "/api/todolists/{todo_list_id}/todoitems/{id}" do
    parameter name: :todo_list_id, in: :path, type: :integer, description: "ID of the todo list"
    parameter name: :id, in: :path, type: :integer, description: "ID of the todo item"

    let(:todo_list) { create(:todo_list) }
    let(:todo_list_id) { todo_list.id }
    let!(:todo_item) { create(:todo_item, todo_list: todo_list) }
    let(:id) { todo_item.id }

    put "Update a todo item" do
      tags "Todo Items"
      description "Updates an existing todo item"
      consumes "application/json"
      produces "application/json"

      parameter name: :todo_item_params, in: :body, schema: {
        type: :object,
        properties: {
          description: { type: :string },
          completed: { type: :boolean }
        }
      }

      let(:todo_item_params) do
        {
          description: "Updated description",
          completed: true
        }
      end

      response 200, "Todo item updated" do
        schema "$ref" => "#/components/schemas/TodoItem"

        it "updates the todo item with the correct attributes" do
          submit_request(self.class.metadata)
          todo_item.reload
          expect(todo_item.description).to eq("Updated description")
          expect(todo_item.completed).to eq(true)
        end

        include_examples "run test with swagger examples"
      end

      response 422, "Invalid attributes" do
        let(:todo_item_params) { { description: "" } }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end

      response 404, "Todo item not found" do
        let(:id) { -1 }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end

      response 404, "Todo list not found" do
        let(:todo_list_id) { -1 }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end
    end

    delete "Delete a todo item" do
      tags "Todo Items"
      description "Deletes a todo item"

      response 204, "Todo item deleted" do
        it "deletes the todo item" do
          expect { submit_request(self.class.metadata) }.to change(TodoItem, :count).by(-1)
        end

        include_examples "run test with swagger examples"
      end

      response 404, "Todo item not found" do
        let(:id) { -1 }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end

      response 404, "Todo list not found" do
        let(:todo_list_id) { -1 }

        schema type: :object,
          properties: {
            error: { type: :string }
          }

        include_examples "run test with swagger examples"
      end
    end
  end
end
