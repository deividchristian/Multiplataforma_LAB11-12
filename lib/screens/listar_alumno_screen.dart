import 'package:flutter/cupertino.dart';

class ListarAlumnoScreen extends StatelessWidget {
  const ListarAlumnoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'BASE DE DATOS',
          style: TextStyle(
            color: Color(0xFF00E5FF),
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      child: SafeArea(
        child: ListView(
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
      ),
    );
  }

  Widget _buildStudentCard(String initials, String name, String career, bool active) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF0F172A),
            ),
            alignment: Alignment.center,
            child: Text(
              initials, 
              style: const TextStyle(
                color: Color(0xFF00E5FF), 
                fontWeight: FontWeight.w900, 
                fontSize: 18
              )
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name, 
                  style: const TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 16, 
                    color: CupertinoColors.white
                  )
                ),
                const SizedBox(height: 4),
                Text(
                  career, 
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey, 
                    fontSize: 13, 
                    height: 1.5
                  )
                ),
              ],
            ),
          ),
          Icon(
            active ? CupertinoIcons.check_mark_circled_solid : CupertinoIcons.xmark_circle_fill,
            color: active ? CupertinoColors.activeGreen : CupertinoColors.destructiveRed,
            size: 28,
          ),
        ],
      ),
    );
  }
}