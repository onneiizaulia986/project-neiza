import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:project_neiza/auth/login_page.dart';
import 'package:project_neiza/pages/home_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        // Mendengarkan perubahan status autentikasi dari Firebase
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // Jika data berhasil diterima dan user tidak null (valid)
          if (snapshot.hasData) {
            return const HomePage();
          }
          // Jika tidak ada data user yang login, arahkan ke login
          else {
            return const LoginPage();
          }
        },
      ),
    );
  }
}