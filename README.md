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

## ⚠️ Catatan Penting tentang Replit

Karena keterbatasan Swift Package Manager (SwiftPM) di environment NixOS Replit, project Vapor **tidak dapat dijalankan langsung di Replit**. Ini adalah masalah teknis dengan toolchain Swift di Nix environment yang menyebabkan build error.

**Namun**, semua source code sudah lengkap dan siap untuk dijalankan di environment lain!

## Cara Menjalankan

### Option 1: Menggunakan Docker (Recommended) 🐳

Ini adalah cara termudah untuk menjalankan project ini:

```bash
# Build Docker image
docker build -t vapor-starter .

# Jalankan container
docker run -p 5000:5000 vapor-starter
```

Server akan berjalan di `http://localhost:5000`

### Option 2: Menggunakan Swift di Komputer Lokal 💻

Requirements: Swift 5.8+ harus terinstall di komputer Anda.

**Install Swift:**
- macOS: `brew install swift` atau download dari [Swift.org](https://swift.org/download/)
- Ubuntu/Linux: Ikuti instruksi di [Swift.org untuk Linux](https://swift.org/download/#linux)

**Jalankan project:**

```bash
# Clone/download project ini ke komputer lokal
# Lalu di terminal:

# Build project
swift build

# Jalankan server
swift run
```

Server akan berjalan di `http://localhost:5000` atau `http://127.0.0.1:5000`

### Option 3: VS Code Dev Containers 📦

Jika Anda menggunakan VS Code dengan Docker, project ini **sudah include** konfigurasi Dev Container!

1. Install extension "Dev Containers" di VS Code
2. Buka folder project di VS Code
3. VS Code akan mendeteksi `.devcontainer/devcontainer.json` dan menanyakan apakah Anda ingin reopen in container
4. Klik "Reopen in Container" (atau tekan `F1` → "Dev Containers: Reopen in Container")
5. Tunggu container di-build (hanya sekali, pertama kali)
6. Jalankan `swift run` di terminal VS Code

Container akan otomatis:
- Install Swift 5.10
- Forward port 5000 ke host Anda
- Install Swift Language Server extension
- Build dependencies

### Option 4: GitHub Codespaces ☁️

Upload project ke GitHub repository Anda, lalu:
1. Klik "Code" → "Codespaces" → "Create codespace"
2. Di terminal Codespace, jalankan:
```bash
swift build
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

## Catatan Penting

### In-Memory Storage
Project ini menggunakan **in-memory storage** untuk kesederhanaan pembelajaran. Perhatikan bahwa:
- ⚠️ Semua data akan **hilang** ketika aplikasi di-restart
- ⚠️ **Tidak thread-safe** - untuk production perlu proper synchronization atau database
- ✅ Cocok untuk belajar dan development
- ✅ Untuk production, gunakan database seperti PostgreSQL, MySQL, atau SQLite dengan **Fluent ORM**

### Production Considerations
Untuk membawa project ini ke production:
1. Tambahkan Fluent ORM dan database driver (PostgreSQL/MySQL/SQLite)
2. Implementasi migrations untuk schema management
3. Tambahkan validation pada input data
4. Implementasi proper error handling dan logging
5. Setup authentication & authorization
6. Tambahkan rate limiting dan security middleware
7. Implementasi comprehensive testing (unit + integration tests)

---

Selamat belajar Swift backend dengan Vapor! 🎉
