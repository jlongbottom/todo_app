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

  test "should validate description length" do
    task = Task.new(title: "Test Task", description: "0123456789" * (100))
    assert_not task.valid?
    assert_includes task.errors[:description], "too long"

    task.description = "Test Description"
    assert task.valid?
  end
end
