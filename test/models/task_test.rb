require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "requires a title and a project" do
    task = Task.new
    assert_not task.valid?
    assert task.errors.of_kind?(:title, :blank)
    assert task.errors.of_kind?(:project, :blank)
  end

  test "is not done by default" do
    assert_not Task.new.done?
  end
end
