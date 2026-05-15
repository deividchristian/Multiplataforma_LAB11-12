import 'package:flutter/material.dart';

class ListarAlumnoScreen extends StatelessWidget {
  const ListarAlumnoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BASE DE DATOS')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildStudentCard('JP', 'Juan Pérez Alvarado', 'Desarrollo de Software - VI Ciclo', true),
          _buildStudentCard('MG', 'Maria Garcia Mendoza', 'Diseño y Desarrollo UX - V Ciclo', true),
          _buildStudentCard('RL', 'Ricardo López Torres', 'Redes y Comunicaciones - II Ciclo', false),
          _buildStudentCard('AC', 'Ana Castro Villanueva', 'Data Science - VI Ciclo', true),
          _buildStudentCard('CM', 'Carlos Mendoza Ruiz', 'Mecatrónica Industrial - III Ciclo', true),
          _buildStudentCard('LV', 'Lucia Vargas Soto', 'Diseño Industrial - IV Ciclo', false),
          _buildStudentCard('DS', 'Diego Salazar Ramos', 'Inteligencia Artificial - I Ciclo', true),
          _buildStudentCard('FP', 'Fernando Paredes', 'Ciberseguridad - III Ciclo', true),
        ],
      ),
    );
  }

  Widget _buildStudentCard(String initials, String name, String career, bool active) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: const Color(0xFF0F172A),
          foregroundColor: const Color(0xFF00E5FF),
          child: Text(initials, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text(career, style: const TextStyle(color: Colors.white54, fontSize: 13, height: 1.5)),
        trailing: Icon(active ? Icons.check_circle : Icons.cancel, color: active ? Colors.greenAccent : Colors.redAccent),
      ),
    );
  }
}