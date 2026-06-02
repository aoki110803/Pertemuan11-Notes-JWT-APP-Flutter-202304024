class ApiConfig {
  // Ganti dengan IP server Laravel Anda
  // Jika emulator Android: 10.0.2.2
  // Jika device fisik: IP lokal PC (contoh: 192.168.1.10)
  static const String baseUrl = 'https://aristocratically-introspectable-nidia.ngrok-free.dev/api';
 
  static const String login    = '$baseUrl/login';
  static const String register = '$baseUrl/register';
  static const String logout   = '$baseUrl/logout';
  static const String profile  = '$baseUrl/me';
  static const String notes    = '$baseUrl/notes';
}
