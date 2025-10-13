FactoryBot.define do
  factory :todo_item do
    association :todo_list
    sequence(:description) { |n| "Todo item #{n}" }
    completed { false }
  end
end
