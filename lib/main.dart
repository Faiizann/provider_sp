import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_sp/auth_provider.dart';
import 'package:provider_sp/home.dart';
import 'package:provider_sp/login.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AuthProvider()..loadingLoginStatus(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowMaterialGrid: false,
      home: Consumer<AuthProvider>(
        builder: (context, auth, child) => auth.isLogin ? const HomeScreen() : const LoginScreen(),
      ),
    );
  }
}
