# Vapor Starter Project

## Overview
Starter project untuk belajar Swift backend menggunakan Vapor framework. Mengimplementasikan REST API sederhana dengan CRUD operations untuk Todo items menggunakan in-memory storage.

## Current State
- Project struktur telah dibuat dengan MVC pattern
- Swift 5.8 terinstall (tapi tidak dapat build di Nix environment)
- Vapor 4.89.0 sebagai dependency
- REST API dengan endpoints lengkap untuk Todo management
- In-memory data storage
- Dockerfile tersedia untuk deployment
- **LIMITASI**: SwiftPM tidak kompatibel dengan NixOS di Replit - project harus dijalankan di environment lain (Docker, local machine, VS Code Dev Containers, atau GitHub Codespaces)

## Project Architecture
- **Framework**: Vapor 4.x
- **Language**: Swift 5.8+
- **Pattern**: MVC (Model-View-Controller)
- **Storage**: In-memory (array)
- **Server**: Configured untuk bind ke 0.0.0.0:5000

## Structure
```
Sources/App/
  ├── main.swift - Entry point
  ├── configure.swift - App configuration
  ├── routes.swift - Route definitions
  ├── Models/
  │   └── Todo.swift - Todo model dan request DTOs
  └── Controllers/
      └── TodoController.swift - CRUD logic
```

## Recent Changes
- 2025-11-04: Initial project setup dengan Vapor starter template
- Implementasi Todo CRUD API dengan 7 endpoints
- Dokumentasi lengkap dalam README

## Dependencies
- vapor: 4.89.0+

## Next Steps (Future Enhancements)
- Database integration dengan Fluent ORM
- Input validation
- Authentication/Authorization
- Error handling yang lebih robust
- Unit tests expansion
