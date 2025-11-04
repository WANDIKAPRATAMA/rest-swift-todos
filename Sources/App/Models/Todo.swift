import Vapor

struct Todo: Content {
    var id: UUID?
    var title: String
    var isCompleted: Bool
    
    init(id: UUID? = nil, title: String, isCompleted: Bool = false) {
        self.id = id ?? UUID()
        self.title = title
        self.isCompleted = isCompleted
    }
}

struct CreateTodoRequest: Content {
    var title: String
}

struct UpdateTodoRequest: Content {
    var title: String?
    var isCompleted: Bool?
}
