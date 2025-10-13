require "rails_helper"

RSpec.describe TodoList, type: :model do
  describe "validations" do
    it { is_expected.to have_many(:todo_items).dependent(:destroy) }
  end
end
