require "test_helper"

class ProjectTest < ActiveSupport::TestCase
  test "requires a title" do
    assert_not Project.new(title: "").valid?
  end

  test "destroys its tasks" do
    project = projects(:one)
    assert_difference("Task.count", -project.tasks.count) { project.destroy }
  end
end
