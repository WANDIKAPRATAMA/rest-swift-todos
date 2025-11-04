# Vapor Starter Project

Selamat datang di starter project untuk belajar Swift backend menggunakan Vapor framework! 🚀

## Tentang Project

Ini adalah project starter sederhana yang mendemonstrasikan pembuatan REST API menggunakan Vapor. Project ini mengimplementasikan CRUD (Create, Read, Update, Delete) operations untuk Todo items dengan in-memory storage.

## Fitur

- ✅ REST API dengan endpoint CRUD lengkap
- ✅ Routing HTTP methods (GET, POST, PUT, DELETE)
- ✅ JSON request/response handling
- ✅ Error handling dengan pesan yang informatif
- ✅ In-memory data storage
- ✅ Struktur project yang terorganisir dengan MVC pattern

## Struktur Project

```
vapor-starter/
├── Package.swift              # Dependencies dan konfigurasi Swift Package
├── Sources/
│   └── App/
│       ├── main.swift         # Entry point aplikasi
│       ├── configure.swift    # Konfigurasi aplikasi
│       ├── routes.swift       # Definisi routing
│       ├── Models/
│       │   └── Todo.swift     # Model data Todo
│       └── Controllers/
│           └── TodoController.swift  # Logic untuk handle Todo operations
└── Tests/
    └── AppTests/
        └── AppTests.swift     # Unit tests
```

## Cara Menjalankan

Project ini akan otomatis berjalan di Replit. Server akan start di `http://0.0.0.0:5000`

Atau untuk menjalankan manual:

```bash
swift run
```

## API Endpoints

### 1. Root Endpoint
```
GET /
```
Menampilkan informasi API dan list semua endpoints yang tersedia.

### 2. Health Check
```
GET /health
```
Mengecek status aplikasi.

**Response:**
```json
{
  "status": "OK",
  "timestamp": "2025-11-04T10:30:00Z"
}
```

### 3. Get All Todos
```
GET /todos
```
Mendapatkan semua todo items.

**Response:**
```json
[
  {
    "id": "123e4567-e89b-12d3-a456-426614174000",
    "title": "Belajar Swift",
    "isCompleted": false
  }
]
```

### 4. Create Todo
```
POST /todos
Content-Type: application/json
```

**Request Body:**
```json
{
  "title": "Belajar Vapor"
}
```

**Response:**
```json
{
  "id": "123e4567-e89b-12d3-a456-426614174000",
  "title": "Belajar Vapor",
  "isCompleted": false
}
```

### 5. Get Todo by ID
```
GET /todos/:id
```

**Response:**
```json
{
  "id": "123e4567-e89b-12d3-a456-426614174000",
  "title": "Belajar Vapor",
  "isCompleted": false
}
```

### 6. Update Todo
```
PUT /todos/:id
Content-Type: application/json
```

**Request Body:**
```json
{
  "title": "Belajar Vapor - Updated",
  "isCompleted": true
}
```

**Response:**
```json
{
  "id": "123e4567-e89b-12d3-a456-426614174000",
  "title": "Belajar Vapor - Updated",
  "isCompleted": true
}
```

### 7. Delete Todo
```
DELETE /todos/:id
```

**Response:** `204 No Content`

## Contoh Penggunaan dengan curl

```bash
# Create a new todo
curl -X POST http://localhost:5000/todos \
  -H "Content-Type: application/json" \
  -d '{"title": "Belajar Swift Backend"}'

# Get all todos
curl http://localhost:5000/todos

# Update todo (ganti {id} dengan UUID yang didapat dari create)
curl -X PUT http://localhost:5000/todos/{id} \
  -H "Content-Type: application/json" \
  -d '{"isCompleted": true}'

# Delete todo
curl -X DELETE http://localhost:5000/todos/{id}
```

## Teknologi yang Digunakan

- **Swift 5.8+** - Bahasa pemrograman
- **Vapor 4.x** - Web framework untuk Swift
- **Swift Package Manager** - Dependency management

## Belajar Lebih Lanjut

### Konsep Penting dalam Vapor

1. **Routes**: Mendefinisikan endpoint API dan menghubungkan dengan controller
2. **Controllers**: Mengatur logic bisnis aplikasi
3. **Models**: Representasi data dan struktur
4. **Content Protocol**: Untuk encoding/decoding JSON
5. **Request/Response**: Handling HTTP requests dan responses

### Langkah Selanjutnya

Setelah memahami starter project ini, Anda bisa:

1. ✨ Menambahkan database persistence (PostgreSQL, MySQL, SQLite)
2. ✨ Implementasi validation untuk input
3. ✨ Menambahkan authentication & authorization
4. ✨ Membuat relasi antar model (one-to-many, many-to-many)
5. ✨ Menambahkan middleware untuk logging, CORS, dll
6. ✨ Implementasi pagination untuk list endpoints
7. ✨ Menambahkan unit tests dan integration tests

### Resources

- [Vapor Documentation](https://docs.vapor.codes/)
- [Swift Language Guide](https://docs.swift.org/swift-book/)
- [Vapor Discord Community](https://discord.gg/vapor)

## Catatan

Project ini menggunakan in-memory storage, jadi semua data akan hilang ketika aplikasi di-restart. Untuk production, gunakan database seperti PostgreSQL atau MySQL dengan Fluent ORM.

---

Selamat belajar Swift backend dengan Vapor! 🎉
