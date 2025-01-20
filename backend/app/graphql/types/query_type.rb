# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :node, Types::NodeType, null: true, description: "Fetches an object given its ID." do
      argument :id, ID, required: true, description: "ID of the object."
    end

    def node(id:)
      context.schema.object_from_id(id, context)
    end

    field :nodes, [ Types::NodeType, null: true ], null: true, description: "Fetches a list of objects given a list of IDs." do
      argument :ids, [ ID ], required: true, description: "IDs of the objects."
    end

    def nodes(ids:)
      ids.map { |id| context.schema.object_from_id(id, context) }
    end

    # Fetch all tasks
    field :tasks, [ Types::TaskType ], null: false, description: "Fetch all tasks"
    def tasks
      Task.all
    end

    # Fetch a task by ID
    field :task, Types::TaskType, null: false, description: "Fetch a task by ID" do
      argument :id, ID, required: true, description: "ID of the task"
    end

    def task(id:)
      Task.find(id)
    end

    # Fetch tasks by completed status
    field :tasks_by_completed_status, [ Types::TaskType ], null: false, description: "Fetch tasks by completed status" do
      argument :completed, Boolean, required: true, description: "Completed status"
    end

    def tasks_by_completed_status(completed:)
      Task.where(completed: completed)
    end
  end
end
