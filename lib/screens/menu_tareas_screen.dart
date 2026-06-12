import 'package:flutter/cupertino.dart';
import 'package:seccion_a_app/screens/perfil_screen.dart';
import 'package:seccion_a_app/screens/registrar_alumno_screen.dart';
import 'package:seccion_a_app/screens/listar_alumno_screen.dart';
import 'package:seccion_a_app/screens/registro_tareas_screen.dart';
import 'package:seccion_a_app/screens/faq_screen.dart';

class MenuTareasScreen extends StatelessWidget {
  const MenuTareasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        automaticallyImplyLeading: false, // Oculta el botón de retroceso
        border: null, // Sin borde inferior
        middle: Text(
          'PANEL DE CONTROL',
          style: TextStyle(
            color: Color(0xFF00E5FF),
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            _buildMenuCard(context, CupertinoIcons.person_solid, 'Mi Perfil', 'Información académica', const PerfilScreen()),
            _buildMenuCard(context, CupertinoIcons.person_add_solid, 'Matricular Alumno', 'Nuevos ingresos', const RegistrarAlumnoScreen()),
            _buildMenuCard(context, CupertinoIcons.tray_2_fill, 'Base de Datos Alumnos', 'Directorio completo', const ListarAlumnoScreen()),
            _buildMenuCard(context, CupertinoIcons.doc_text_fill, 'Gestor de Tareas', 'Asignaciones técnicas', const RegistroTareasScreen()),
            _buildMenuCard(context, CupertinoIcons.headphones, 'Soporte y FAQ', 'Resolución de dudas', const FaqScreen()),
            
            const SizedBox(height: 20),
            
            // Botón de Desconectar
            Container(
              decoration: BoxDecoration(
                color: CupertinoColors.destructiveRed.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: const Row(
                  children: [
                    Icon(CupertinoIcons.power, color: CupertinoColors.destructiveRed),
                    SizedBox(width: 16),
                    Text(
                      'Desconectar Sistema', 
                      style: TextStyle(
                        color: CupertinoColors.destructiveRed, 
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Método auxiliar adaptado a Cupertino
  Widget _buildMenuCard(BuildContext context, IconData icon, String title, String subtitle, Widget screen) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        onPressed: () => Navigator.push(context, CupertinoPageRoute(builder: (context) => screen)),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF00E5FF).withOpacity(0.15), 
                borderRadius: BorderRadius.circular(12)
              ),
              child: Icon(icon, size: 28, color: const Color(0xFF00E5FF)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title, 
                    style: const TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 16, 
                      color: CupertinoColors.white
                    )
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle, 
                    style: const TextStyle(
                      color: CupertinoColors.systemGrey, 
                      fontSize: 12
                    )
                  ),
                ],
              ),
            ),
            const Icon(CupertinoIcons.chevron_right, size: 16, color: CupertinoColors.systemGrey),
          ],
        ),
      ),
    );
  }
}