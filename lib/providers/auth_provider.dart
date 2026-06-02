import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../services/storage_service.dart';
 
class AuthProvider with ChangeNotifier {
  final _storage = StorageService();
  String? _token;
  bool _isLoading = false;
  String? _errorMessage;
 
  String?  get token        => _token;
  bool     get isLoading    => _isLoading;
  bool     get isAuthenticated => _token != null;
  String?  get errorMessage => _errorMessage;
 
  // ── Cek sesi saat app dibuka ──────────────────────────────
  Future<void> checkSession() async {
    _token = await _storage.getToken();
    notifyListeners();
  }
 
  // ── Login ─────────────────────────────────────────────────
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final res = await http.post(
        Uri.parse(ApiConfig.login),
        headers: {
          'Content-Type': 'application/json', 
          'Accept': 'application/json',
          
          },
        body: jsonEncode({'email': email, 'password': password}),
      );
      final data = jsonDecode(res.body);
      if (res.statusCode == 200 && data['token'] != null) {
        _token = data['token'];
        await _storage.saveToken(_token!);
        _setLoading(false);
        return true;
      }
      _errorMessage = data['message'] ?? 'Login gagal';
    } catch (e) {
      _errorMessage = 'Tidak dapat terhubung ke server';
    }
    _setLoading(false);
    return false;
  }
 
  // ── Register ──────────────────────────────────────────────
  Future<bool> register(String name, String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final res = await http.post(
        Uri.parse(ApiConfig.register),
        headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
        body: jsonEncode({'name': name, 'email': email, 'password': password,
                          'password_confirmation': password}),
      );
      final data = jsonDecode(res.body);
      if (res.statusCode == 201 && data['token'] != null) {
        _token = data['token'];
        await _storage.saveToken(_token!);
        _setLoading(false);
        return true;
      }
      _errorMessage = data['message'] ?? 'Registrasi gagal';
    } catch (e) {
      _errorMessage = 'Tidak dapat terhubung ke server';
    }
    _setLoading(false);
    return false;
  }
 
  // ── Logout ────────────────────────────────────────────────
  Future<void> logout(String token) async {
    try {
      await http.post(
        Uri.parse(ApiConfig.logout),
        headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
      );
    } catch (_) {}
    _token = null;
    await _storage.deleteToken();
    notifyListeners();
  }
 
  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }
}
