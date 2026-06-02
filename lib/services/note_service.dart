import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/note_model.dart';
 
class NoteService {
  Map<String, String> _headers(String token) => {
    'Content-Type':  'application/json',
    'Accept':        'application/json',
    'Authorization': 'Bearer $token',
  };
 
  // GET semua catatan
  Future<List<Note>> getNotes(String token) async {
    final res = await http.get(
      Uri.parse(ApiConfig.notes),
      headers: _headers(token),
    );
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body)['data'];
      return data.map((e) => Note.fromJson(e)).toList();
    }
    throw Exception('Gagal memuat catatan');
  }
 
  // POST buat catatan baru
  Future<Note> createNote(String token, String title, String content) async {
    final res = await http.post(
      Uri.parse(ApiConfig.notes),
      headers: _headers(token),
      body: jsonEncode({'title': title, 'content': content}),
    );
    if (res.statusCode == 201) {
      return Note.fromJson(jsonDecode(res.body)['data']);
    }
    throw Exception('Gagal membuat catatan');
  }
 
  // PUT update catatan
  Future<Note> updateNote(String token, int id, String title, String content) async {
    final res = await http.put(
      Uri.parse('${ApiConfig.notes}/$id'),
      headers: _headers(token),
      body: jsonEncode({'title': title, 'content': content}),
    );
    if (res.statusCode == 200) {
      return Note.fromJson(jsonDecode(res.body)['data']);
    }
    throw Exception('Gagal mengupdate catatan');
  }
 
  // DELETE hapus catatan
  Future<void> deleteNote(String token, int id) async {
    final res = await http.delete(
      Uri.parse('${ApiConfig.notes}/$id'),
      headers: _headers(token),
    );
    if (res.statusCode != 200) {
      throw Exception('Gagal menghapus catatan');
    }
  }
}
