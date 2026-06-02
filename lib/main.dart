import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'views/login_view.dart';
import 'views/home_view.dart';
 
void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => AuthProvider(), child: const MyApp()),
  );
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes JWT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const _SplashRouter(),
    );
  }
}
 
class _SplashRouter extends StatefulWidget {
  const _SplashRouter();
  @override State<_SplashRouter> createState() => _SplashRouterState();
}
 
class _SplashRouterState extends State<_SplashRouter> {
  @override
  void initState() {
    super.initState();
    _check();
  }
 
  Future<void> _check() async {
    final auth = context.read<AuthProvider>();
    await auth.checkSession();
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(
      builder: (_) => auth.isAuthenticated ? const HomeView() : const LoginView(),
    ));
  }
 
  @override
  Widget build(BuildContext context) =>
    const Scaffold(body: Center(child: CircularProgressIndicator()));
}
