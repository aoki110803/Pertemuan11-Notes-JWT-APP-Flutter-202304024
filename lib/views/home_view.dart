import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../models/note_model.dart';
import '../services/note_service.dart';
import 'login_view.dart';
 
class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override State<HomeView> createState() => _HomeViewState();
}
 
class _HomeViewState extends State<HomeView> {
  final _svc = NoteService();
  List<Note> _notes = [];
  bool _loading = true;
 
  @override
  void initState() {
    super.initState();
    _loadNotes();
  }
 
  Future<void> _loadNotes() async {
    final token = context.read<AuthProvider>().token!;
    setState(() => _loading = true);
    try {
      _notes = await _svc.getNotes(token);
    } catch (e) {
      _showSnack('Gagal memuat catatan');
    }
    setState(() => _loading = false);
  }
 
  Future<void> _showNoteDialog({Note? note}) async {
    final titleCtrl   = TextEditingController(text: note?.title);
    final contentCtrl = TextEditingController(text: note?.content);
    final token = context.read<AuthProvider>().token!;
    await showDialog(context: context, builder: (ctx) => AlertDialog(
      title: Text(note == null ? 'Catatan Baru' : 'Edit Catatan'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: titleCtrl,
          decoration: const InputDecoration(labelText: 'Judul')),
        TextField(controller: contentCtrl, maxLines: 3,
          decoration: const InputDecoration(labelText: 'Isi')),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx),
          child: const Text('Batal')),
        ElevatedButton(
          onPressed: () async {
            Navigator.pop(ctx);
            if (note == null) {
              await _svc.createNote(token, titleCtrl.text, contentCtrl.text);
            } else {
              await _svc.updateNote(token, note.id, titleCtrl.text, contentCtrl.text);
            }
            _loadNotes();
          },
          child: const Text('Simpan'),
        ),
      ],
    ));
  }
 
  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
 
  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catatan Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.logout(auth.token!);
              if (!mounted) return;
              Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (_) => const LoginView()),
                (_) => false);
            },
          )
        ],
      ),
      body: _loading
        ? const Center(child: CircularProgressIndicator())
        : _notes.isEmpty
          ? const Center(child: Text('Belum ada catatan.'))
          : ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (_, i) {
                final n = _notes[i];
                return ListTile(
                  title:    Text(n.title),
                  subtitle: Text(n.content, maxLines: 2, overflow: TextOverflow.ellipsis),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.edit),
                      onPressed: () => _showNoteDialog(note: n)),
                    IconButton(icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await _svc.deleteNote(auth.token!, n.id);
                        _loadNotes();
                      }),
                  ]),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNoteDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
