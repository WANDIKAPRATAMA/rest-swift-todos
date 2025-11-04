import Vapor

func routes(_ app: Application) throws {
    app.get { req async in
        return [
            "message": "Selamat datang di Vapor Starter API!",
            "endpoints": [
                "GET /": "Halaman ini",
                "GET /health": "Health check",
                "GET /todos": "Mendapatkan semua todos",
                "POST /todos": "Membuat todo baru",
                "GET /todos/:id": "Mendapatkan todo berdasarkan ID",
                "PUT /todos/:id": "Mengupdate todo",
                "DELETE /todos/:id": "Menghapus todo"
            ]
        ]
    }
    
    app.get("health") { req async in
        return ["status": "OK", "timestamp": Date().ISO8601Format()]
    }
    
    let todoController = TodoController()
    
    let todos = app.grouped("todos")
    todos.get(use: todoController.index)
    todos.post(use: todoController.create)
    todos.get(":id", use: todoController.show)
    todos.put(":id", use: todoController.update)
    todos.delete(":id", use: todoController.delete)
}
