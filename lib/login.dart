import 'package:flutter/material.dart';
import 'signup.dart';

class LoginPage extends StatelessWidget {
  // Definimos la URL del logo aquí para facilitar el cambio futuro
  final String _logoUrl = 'https://raw.githubusercontent.com/JazminAnaya/Imagenes-de-Figma-Cinepolis-Valtierra/refs/heads/main/Logo.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 80),

            // --- NUEVA CABECERA HORIZONTAL ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo Circular
                ClipOval(
                  child: Image.network(
                    _logoUrl,
                    height: 60, // Ajusta el tamaño según necesites
                    width: 60,
                    fit: BoxFit.cover, // Importante para que no se deforme
                  ),
                ),
                const SizedBox(width: 15), // Espacio entre logo y texto
                // Título
                Text(
                  "Cinépolis\nValtierra", // Usamos \n para salto de línea si es largo
                  style: TextStyle(
                    fontSize: 22, // Ajustado ligeramente el tamaño
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF003399),
                  ),
                ),
              ],
            ),
            // ---------------------------------

            const SizedBox(height: 40),
            TextField(
              decoration: InputDecoration(
                labelText: 'Correo Electrónico',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email, color: Color(0xFF003399)),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock, color: Color(0xFF003399)),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {}, // Lógica de Firebase aquí
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF003399), // Azul Rey
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('INICIAR SESIÓN'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpPage()));
              },
              child: const Text('¿No tienes cuenta? Regístrate aquí', 
                style: TextStyle(color: Color(0xFF003399))),
            ),
          ],
        ),
      ),
    );
  }
}