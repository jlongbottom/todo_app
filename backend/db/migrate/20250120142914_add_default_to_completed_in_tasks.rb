class AddDefaultToCompletedInTasks < ActiveRecord::Migration[6.1]
  def change
    change_column_default :tasks, :completed, from: nil, to: false
    Task.where(completed: nil).update_all(completed: false)
  end
end
