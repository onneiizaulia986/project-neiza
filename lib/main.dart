import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'auth/auth_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Project Neiza',
      
      // ==========================================
      // TEMA MULTI-COLOR PASTEL FIXED (SUDAH FIX)
      // ==========================================
      theme: ThemeData(
        useMaterial3: true,
        
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4F1F4), // Base Sky Blue
          primary: const Color(0xFFFFB7B2),   // Coral/Pink Pastel
          secondary: const Color(0xFFE8AEFF), // Lilac Pastel
          background: const Color(0xFFF0FFF4), // Soft Mint Green
        ),
        
        scaffoldBackgroundColor: const Color(0xFFF2FDF8), 
        
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20), 
            borderSide: const BorderSide(color: Color(0xFFE2C9FF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Color(0xFFE2C9FF), width: 1.5), 
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Color(0xFFB388FF), width: 2), 
          ),
          labelStyle: const TextStyle(color: Colors.purple, fontWeight: FontWeight.w500),
        ),
        
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFFB7B2), // Warna Coral/Pink Pastel
            foregroundColor: const Color(0xFF5C3D3D), // Warna teks cokelat gelap (SUDAH FIX)
            minimumSize: const Size.fromHeight(54),
            elevation: 2,
            shadowColor: const Color(0xFFFFB7B2).withOpacity(0.4), 
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
        ),
        
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF4EA5D9), 
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
        
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFD4F1F4), 
          foregroundColor: Colors.black87,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      // ==========================================

      home: const AuthPage(),
    );
  }
}
