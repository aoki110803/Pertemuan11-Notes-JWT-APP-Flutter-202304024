# Notes JWT App

Aplikasi mobile sederhana berbasis Flutter yang digunakan untuk mengelola catatan (Notes) dengan sistem autentikasi JWT. Aplikasi ini terhubung ke Backend Laravel 10 melalui REST API dan mendukung fitur registrasi, login, penyimpanan token secara aman, serta operasi CRUD pada data catatan.

## Teknologi yang Digunakan

Flutter

Provider

HTTP Package

Flutter Secure Storage

Laravel REST API

JWT Authentication

## Fitur

Autentikasi pengguna menggunakan JWT Token.

Registrasi akun baru.

Login dan logout pengguna.

Penyimpanan token secara aman menggunakan Flutter Secure Storage.

Menampilkan daftar catatan pengguna.

Menambahkan catatan baru.

Mengubah catatan.

Menghapus catatan.

Auto login ketika aplikasi dibuka kembali.

## Struktur Folder

```text
lib/
├── config/
│   └── api_config.dart
├── models/
│   └── note_model.dart
├── providers/
│   └── auth_provider.dart
├── services/
│   ├── note_service.dart
│   └── storage_service.dart
├── views/
│   ├── login_view.dart
│   ├── register_view.dart
│   └── home_view.dart
└── main.dart
```

## Instalasi

Clone repository kemudian masuk ke folder project.

```bash
git clone https://github.com/username/nama_repo.git
cd nama_folder
```

Install seluruh dependency yang dibutuhkan.

```bash
flutter pub get
```

## Konfigurasi API

Buka file berikut:

```dart
lib/config/api_config.dart
```

Sesuaikan nilai Base URL dengan alamat server Laravel yang digunakan.

Android Emulator:

```text
http://10.0.2.2:8000/api
```
atau

```text
http://link_ngrok/api
```

Pastikan perangkat dan server berada pada jaringan yang sama.

## Menjalankan Aplikasi

Pastikan backend Laravel telah berjalan terlebih dahulu.

Jalankan aplikasi Flutter dengan perintah:

```bash
flutter run
```

Untuk melihat daftar device yang tersedia:

```bash
flutter devices
```

## Alur Autentikasi

Pengguna melakukan registrasi atau login.

Server Laravel mengembalikan JWT Token.

Token disimpan menggunakan Flutter Secure Storage.

Setiap request API mengirimkan Authorization Bearer Token.

Saat aplikasi dibuka kembali, token diperiksa untuk menentukan status login pengguna.

## API yang Digunakan

```http
POST   /api/register
POST   /api/login
POST   /api/logout
GET    /api/me

GET    /api/notes
POST   /api/notes
PUT    /api/notes/{id}
DELETE /api/notes/{id}
```

## Dependency

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  http: ^1.2.1
  flutter_secure_storage: ^9.2.2
```

