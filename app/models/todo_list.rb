# == Schema Information
#
# Table name: todo_lists
#
#  id   :integer          not null, primary key
#  name :string           not null
#
class TodoList < ApplicationRecord
  has_many :todo_items, dependent: :destroy
end
