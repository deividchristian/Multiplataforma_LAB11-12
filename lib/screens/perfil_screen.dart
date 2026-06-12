import 'package:flutter/cupertino.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'IDENTIDAD',
          style: TextStyle(
            color: Color(0xFF00E5FF),
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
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
                      BoxShadow(
                        color: const Color(0xFF00E5FF).withOpacity(0.3), 
                        blurRadius: 25, 
                        spreadRadius: 2
                      )
                    ]
                  ),
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF1E293B),
                    ),
                    child: const Icon(CupertinoIcons.person_solid, size: 80, color: Color(0xFF00E5FF)),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'Deivid Christian Flores Vargas',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26, 
                  fontWeight: FontWeight.w900, 
                  color: CupertinoColors.white
                ),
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
                  style: TextStyle(
                    fontSize: 14, 
                    color: Color(0xFF00E5FF), 
                    fontWeight: FontWeight.bold, 
                    letterSpacing: 1
                  ),
                ),
              ),
              const SizedBox(height: 40),
              _buildInfoCard(CupertinoIcons.mail, 'Correo Electrónico', 'deivid.flores@tecsup.edu.pe'),
              _buildInfoCard(CupertinoIcons.qrcode, 'Código Universitario', 'TC-2026-DFV'),
              _buildInfoCard(CupertinoIcons.location, 'Campus Principal', 'Santa Anita, Lima'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 30, color: const Color(0xFF00E5FF)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 12, color: CupertinoColors.systemGrey)),
                const SizedBox(height: 4),
                Text(data, style: const TextStyle(fontSize: 16, color: CupertinoColors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}