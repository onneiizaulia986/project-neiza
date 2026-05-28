import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        actions: [
          IconButton(
            onPressed: _signOut,
            icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 3,
            shadowColor: const Color(0xFFD4F1F4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Bingkai Foto Profil Lingkaran Pastel yang Sudah Diperbaiki
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD4F1F4), // Sky Blue Pastel
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF4EA5D9), width: 2),
                    ),
                    child: const Icon(Icons.face_retouching_natural_rounded, size: 50, color: Color(0xFF4EA5D9)),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Hooray! Kamu Berhasil Masuk",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF5C3D3D)),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2FDF8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    // Teks Rata Tengah yang Sudah Diperbaiki (TextAlign.center)
                    child: Text(
                      user?.email ?? "email@kamu.com",
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 32),
                  OutlinedButton.icon(
                    onPressed: _signOut,
                    icon: const Icon(Icons.power_settings_new_rounded),
                    label: const Text("Sign Out"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: const BorderSide(color: Colors.redAccent, width: 1.5),
                      minimumSize: const Size(160, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}