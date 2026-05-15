import 'package:flutter/material.dart';

class RegistroTareasScreen extends StatelessWidget {
  const RegistroTareasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('WORKFLOW')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(hintText: 'Añadir nueva tarea o proyecto...', prefixIcon: Icon(Icons.add_task)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                      child: const Icon(Icons.send),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildTaskItem('Laboratorio 07_08 Flutter', 'Desarrollo de Apps', 'Crítica', Colors.redAccent),
                  _buildTaskItem('Entrenar Modelo de IA', 'Inteligencia Artificial', 'Media', Colors.orangeAccent),
                  _buildTaskItem('Script Python para LDR', 'Internet de las Cosas', 'Alta', Colors.redAccent),
                  _buildTaskItem('Validación de Token GitHub', 'Herramientas IT', 'Baja', Colors.greenAccent),
                  _buildTaskItem('Prototipo en Figma', 'Diseño UX/UI', 'Media', Colors.orangeAccent),
                  _buildTaskItem('Despliegue de Servidor web', 'Cloud Computing', 'Crítica', Colors.redAccent),
                  _buildTaskItem('Mantenimiento UptimeRobot', 'Redes', 'Baja', Colors.greenAccent),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskItem(String title, String course, String priority, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        leading: Icon(Icons.data_object, color: color, size: 30),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(course, style: const TextStyle(color: Colors.white54, fontSize: 13)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
          child: Text(priority, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
        ),
      ),
    );
  }
}