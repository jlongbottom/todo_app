module Mutations
  class CreateTask < BaseMutation
    argument :title, String, required: true
    argument :description, String, required: false
    argument :completed, Boolean, required: false

    field :task, Types::TaskType, null: false

    def resolve(title:, description: nil, completed: false)
      task = Task.new(title: title, description: description, completed: completed)

      if task.save
        { task: task, errors: [] }
      else
        { task: nil, errors: task.errors.full_messages }
      end
    end
  end
end
  