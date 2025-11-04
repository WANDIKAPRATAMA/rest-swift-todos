import Vapor

final class TodoController {
    private var todos: [Todo] = []
    
    func index(req: Request) async throws -> [Todo] {
        return todos
    }
    
    func create(req: Request) async throws -> Todo {
        let createRequest = try req.content.decode(CreateTodoRequest.self)
        let todo = Todo(title: createRequest.title)
        todos.append(todo)
        return todo
    }
    
    func show(req: Request) async throws -> Todo {
        guard let idString = req.parameters.get("id"),
              let id = UUID(uuidString: idString),
              let todo = todos.first(where: { $0.id == id }) else {
            throw Abort(.notFound, reason: "Todo tidak ditemukan")
        }
        return todo
    }
    
    func update(req: Request) async throws -> Todo {
        guard let idString = req.parameters.get("id"),
              let id = UUID(uuidString: idString),
              let index = todos.firstIndex(where: { $0.id == id }) else {
            throw Abort(.notFound, reason: "Todo tidak ditemukan")
        }
        
        let updateRequest = try req.content.decode(UpdateTodoRequest.self)
        
        if let title = updateRequest.title {
            todos[index].title = title
        }
        
        if let isCompleted = updateRequest.isCompleted {
            todos[index].isCompleted = isCompleted
        }
        
        return todos[index]
    }
    
    func delete(req: Request) async throws -> HTTPStatus {
        guard let idString = req.parameters.get("id"),
              let id = UUID(uuidString: idString),
              let index = todos.firstIndex(where: { $0.id == id }) else {
            throw Abort(.notFound, reason: "Todo tidak ditemukan")
        }
        
        todos.remove(at: index)
        return .noContent
    }
}
