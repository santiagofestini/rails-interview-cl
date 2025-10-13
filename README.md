# Rails Interview Project

A Rails 7 application for managing todo lists with a RESTful API and web interface.

-------------- -------------- -------------- -------------- -------------- -------------- --------------

foreign_key: true/false, qué hace?

El default es false.

Qué hace? Agrega una restricción a nivel base de datos. Esta restricción valida que:
- Registros en la tabla TodoItems no puedan apuntar a una TodoList inexistente. (No puede haber un registro en TodoItem con todo_list_id = "id_de_lista_que_no_existe").
- No se puede borrar una TodoList si quedan TodoItems referenciándola, para seguir cumpliendo con la restricción anterior. (Para este caso sumamos el `dependent: :destroy` en `todo_list.rb`)

Conclusión, en casos como este, donde la existencia de la relación es necesaria para la existencia de la "entidad dependiente" (TodoItem necesita TodoList para tener sentido de existir), agregar el `foreign_key: true` es útil para asegurarnos no quedar con registros huérfanos.

-------------- -------------- -------------- -------------- -------------- -------------- --------------

Decisiones tomadas??
- Agregué: swagger - rubocop - factory-bot - shoulda-matchers - annotaterb - bootstrap para obtener un desarrollo más familiar.
- Definí la acción complete_all para los todo_items de una todo_list como un `Interactor` por lo que habíamos charlado, no se si es el mejor caso de uso, pero espero se entienda la estructura.

-------------- -------------- -------------- -------------- -------------- -------------- --------------

## Setup

### Requirements

- Ruby 3.x
- Rails 7.0.4+
- SQLite3

### Installation

```bash
bundle install
bundle exec rails db:migrate
```

### Running the Application

```bash
bundle exec rails server
```

Visit `http://localhost:3000`

## Features

### Web Interface

- View all todo lists at `/todolists`
- View individual todo list with items at `/todolists/:id`
- Progressive "Complete All" button using Turbo Streams

### REST API

All API endpoints are under `/api` namespace and return JSON.

#### Todo Lists

- `GET /api/todolists` - List all todo lists

#### Todo Items

- `GET /api/todolists/:todo_list_id/todoitems` - List all items in a todo list
- `POST /api/todolists/:todo_list_id/todoitems` - Create a new item
- `PUT /api/todolists/:todo_list_id/todoitems/:id` - Update an item
- `DELETE /api/todolists/:todo_list_id/todoitems/:id` - Delete an item

- Postman Collection: Crunchloop challenge.postman_collection.json

### API Documentation

Swagger/OpenAPI documentation available at:
- UI: `http://localhost:3000/api-docs`
- Spec: `http://localhost:3000/api-docs/v1/swagger.json`

Generate swagger docs:
```bash
RAILS_ENV=test rake rswag
```

## Testing

```bash
# Run all tests
bundle exec rspec

# Run specific test files
rspec spec/models
rspec spec/requests
rspec spec/interactors
```

