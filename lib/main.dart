import 'package:flutter/material.dart';
import 'login.dart';

void main() => runApp(CinepolisApp());

class CinepolisApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinépolis Valtierra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Azul Rey como color primario
        primaryColor: const Color(0xFF003399),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFFFFD700), // Amarillo
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: LoginPage(),
    );
  }
}