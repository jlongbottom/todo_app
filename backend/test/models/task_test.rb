require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "should validate presence of title" do
    task = Task.new
    assert_not task.valid?
    assert_includes task.errors[:title], "Title is required"
    
    task.title = "Test Task"
    assert task.valid?
  end

  test "should have completed default to false" do
    task = Task.new(title: "Test Task", description: "Test Description")
    assert_equal false, task.completed
  end
end
