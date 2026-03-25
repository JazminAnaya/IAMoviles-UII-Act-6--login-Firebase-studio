import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  // Misma URL del logo
  final String _logoUrl = 'https://raw.githubusercontent.com/JazminAnaya/Imagenes-de-Figma-Cinepolis-Valtierra/refs/heads/main/Logo.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro"), // Título corto en el AppBar
        backgroundColor: const Color(0xFF003399),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // --- MISMA CABECERA HORIZONTAL ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipOval(
                  child: Image.network(
                    _logoUrl,
                    height: 50, // Un poco más pequeño para el registro
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 15),
                Text(
                  "Cinépolis Valtierra",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF003399),
                  ),
                ),
              ],
            ),
            // ---------------------------------
            
            const SizedBox(height: 10),
            const Text(
              "Crea tu cuenta de socio",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            _buildTextField("Nombre Completo", Icons.person),
            const SizedBox(height: 15),
            _buildTextField("Correo Electrónico", Icons.email),
            const SizedBox(height: 15),
            _buildTextField("Contraseña", Icons.lock, isObscure: true),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {}, // Lógica de Firebase aquí
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700), // Amarillo
                foregroundColor: Colors.black, // Texto oscuro para contraste
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('CREAR CUENTA', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, {bool isObscure = false}) {
    return TextField(
      obscureText: isObscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF003399)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFFFD700), width: 2),
        ),
        border: OutlineInputBorder(),
      ),
    );
  }
}