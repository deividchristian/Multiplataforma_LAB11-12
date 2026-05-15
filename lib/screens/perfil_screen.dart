import 'package:flutter/material.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IDENTIDAD')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF00E5FF), width: 3),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFF00E5FF).withOpacity(0.3), blurRadius: 25, spreadRadius: 2)
                  ]
                ),
                child: const CircleAvatar(
                  radius: 70,
                  backgroundColor: Color(0xFF1E293B),
                  child: Icon(Icons.person, size: 80, color: Color(0xFF00E5FF)),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Deivid Christian Flores Vargas',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF00E5FF).withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Ingeniería y Tecnología - TECSUP',
                style: TextStyle(fontSize: 14, color: Color(0xFF00E5FF), fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
            ),
            const SizedBox(height: 40),
            _buildInfoCard(Icons.email_outlined, 'Correo Electrónico', 'deivid.flores@tecsup.edu.pe'),
            _buildInfoCard(Icons.qr_code, 'Código Universitario', 'TC-2026-DFV'),
            _buildInfoCard(Icons.location_on_outlined, 'Campus Principal', 'Santa Anita, Lima'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String data) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Icon(icon, size: 30),
        title: Text(title, style: const TextStyle(fontSize: 12, color: Colors.white54)),
        subtitle: Text(data, style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}