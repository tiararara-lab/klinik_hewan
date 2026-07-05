import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Supabase
  await Supabase.initialize(
    url: 'https://ebvdyaijboqtcdyfmmdn.supabase.co', 
    publishableKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVidmR5YWlqYm9xdGNkeWZtbWRuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODMyNTkxODgsImV4cCI6MjA5ODgzNTE4OH0.GuJWRzBsgmCAbNUNfLW2oxTN0-RQOqTi1SrqlxngBhQ', 
  );

  runApp(const MyApp());
}

// Helper untuk akses client Supabase di seluruh aplikasi
final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Klinik Hewan',
      debugShowCheckedModeBanner: false,
     theme: ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color.fromARGB(255, 237, 239, 240),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color.fromARGB(255, 225, 230, 232),
    foregroundColor: Color.fromARGB(255, 79, 81, 85),
    centerTitle: true,
    elevation: 0,
  ),
),
      // Cek apakah user sudah login, jika belum arahkan ke LoginPage
      home: supabase.auth.currentSession != null
          ? const HomePage()
          : const LoginPage(),
    );
  }
}

