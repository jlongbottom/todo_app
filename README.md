# To Do App

## Server:

```
cd backend
bundle install
rails server
```

### GQL Playground:

```
http://localhost:3000/graphiql
```

##### Create a task

```
mutation {
  createTask(input: {title: "Test Task", description: "Test Description"}) {
    task {
      id
      title
      description
      completed
    }
    errors
  }
}
```

##### Get a task by ID

```
{
  task(id: "1") {
    id
    title
    description
    completed
  }
}
```

##### Update a task

```
mutation {
  updateTask(input: {id: "3", title: "test", completed: true}) {
    task {
      id
      completed
    }
    errors
  }
}
```

##### Get all tasks

```
{
  tasks {
    id
    title
    description
    completed
  }
}
```

### Run tests:

```
rails test
```

## Client:

```
cd frontend
npm start
```
