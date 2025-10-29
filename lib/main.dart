import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_quickstart/pages/account_page.dart';
import 'package:supabase_quickstart/pages/login_page.dart';

// *****************************************************************
// TUS CREDENCIALES REALES
// *****************************************************************
// lib/main.dart (Solo la función main y constantes)

// ... Tus constantes de URL y AnonKey aquí ...
const String supabaseUrl = 'https://dftxwwgkfdqwfohhyqkh.supabase.co';
const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRmdHh3d2drZmRxd2ZvaGh5cWtoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjE2NTQzNjYsImV4cCI6MjA3NzIzMDM2Nn0.GFZw_Gw2KYWWSI41DA8vEfZTc14vzi5f4YoJhkCYIjc';
// Nota: La constante supabaseRedirectUrl puede eliminarse si no se usa.

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
    // ¡LÍNEA ELIMINADA! Ya no es necesaria en versiones recientes de Supabase.
    // authCallbackUrl: supabaseRedirectUrl, 
  );
  runApp(const MyApp());
}

// ... el resto del código ...

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supabase Flutter',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.green,
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.green,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.green,
          ),
        ),
      ),
      // Navegación: Muestra AccountPage si ya hay sesión.
      home: supabase.auth.currentSession == null
          ? const LoginPage()
          : const AccountPage(),
    );
  }
}

extension ContextExtension on BuildContext {
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? Theme.of(this).colorScheme.error
            : Theme.of(this).snackBarTheme.backgroundColor,
      ),
    );
  }
}