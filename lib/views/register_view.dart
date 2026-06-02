import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'home_view.dart';
 
class RegisterView extends StatefulWidget {
  const RegisterView({super.key});
  @override State<RegisterView> createState() => _RegisterViewState();
}
 
class _RegisterViewState extends State<RegisterView> {
  final _nameCtrl     = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
 
  Future<void> _register() async {
    final auth = context.read<AuthProvider>();
    final ok = await auth.register(
      _nameCtrl.text.trim(),
      _emailCtrl.text.trim(),
      _passwordCtrl.text,
    );
    if (!mounted) return;
    if (ok) {
      Navigator.pushAndRemoveUntil(context,
        MaterialPageRoute(builder: (_) => const HomeView()),
        (_) => false);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.errorMessage ?? 'Registrasi gagal')));
    }
  }
 
  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          TextField(controller: _nameCtrl,
            decoration: const InputDecoration(labelText: 'Nama')),
          const SizedBox(height: 12),
          TextField(controller: _emailCtrl,
            decoration: const InputDecoration(labelText: 'Email')),
          const SizedBox(height: 12),
          TextField(controller: _passwordCtrl, obscureText: true,
            decoration: const InputDecoration(labelText: 'Password')),
          const SizedBox(height: 24),
          isLoading
            ? const CircularProgressIndicator()
            : ElevatedButton(onPressed: _register,
                child: const Text('Daftar')),
        ]),
      ),
    );
  }
}
