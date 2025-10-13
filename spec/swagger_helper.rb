# frozen_string_literal: true

require 'rails_helper'

RSpec.configure do |config|
  config.swagger_root = Rails.root.join('swagger').to_s
  config.swagger_docs = {
    'v1/swagger.json' => {
      openapi: '3.0.1',
      info: {
        title: 'Todo Lists API V1',
        version: 'v1',
        description: 'API for managing todo lists and todo items'
      },
      paths: {},
      servers: [
        {
          url: 'http://localhost:3000',
          description: 'Development server'
        }
      ],
      components: {
        schemas: {
          TodoList: {
            type: :object,
            properties: {
              id: { type: :integer },
              name: { type: :string },
              created_at: { type: :string, format: 'date-time' },
              updated_at: { type: :string, format: 'date-time' }
            },
            required: ['id', 'name']
          },
          TodoItem: {
            type: :object,
            properties: {
              id: { type: :integer },
              description: { type: :string },
              completed: { type: :boolean },
              todo_list_id: { type: :integer },
              created_at: { type: :string, format: 'date-time' },
              updated_at: { type: :string, format: 'date-time' }
            },
            required: ['id', 'description', 'completed', 'todo_list_id']
          }
        }
      }
    }
  }

  config.swagger_format = :json
end
