import 'package:flutter/cupertino.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'BASE DE CONOCIMIENTO',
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
          children: const [
            _CupertinoFaqItem(
              question: '¿Cómo sincronizo mis tareas con la nube?',
              answer: 'El sistema TECSUP guarda automáticamente el progreso. Si estás offline, se subirá al recuperar la conexión.',
            ),
            _CupertinoFaqItem(
              question: '¿Es posible modificar un perfil de alumno?',
              answer: 'Sí, pero requiere permisos de Nivel 2 (Administrador). Los estudiantes solo tienen acceso de lectura al directorio.',
            ),
            _CupertinoFaqItem(
              question: '¿Qué significa la prioridad "Crítica" en Workflow?',
              answer: 'Se asigna a entregables que vencen en menos de 24 horas o que afectan directamente la nota del ciclo.',
            ),
            _CupertinoFaqItem(
              question: '¿Cómo accedo al material de los laboratorios?',
              answer: 'Debes dirigirte a la Intranet principal. Esta app está enfocada exclusivamente en gestión de identidad y tareas.',
            ),
            _CupertinoFaqItem(
              question: 'El servidor está caído, ¿qué hago?',
              answer: 'Comunícate inmediatamente con el soporte de TI del Campus Santa Anita al anexo 404.',
            ),
            _CupertinoFaqItem(
              question: '¿Cómo recupero mis credenciales?',
              answer: 'Dirígete al portal principal de TECSUP y selecciona "Olvidé mi contraseña" o acércate a soporte técnico presencial.',
            ),
          ],
        ),
      ),
    );
  }
}

// Widget personalizado para reemplazar ExpansionTile
class _CupertinoFaqItem extends StatefulWidget {
  final String question;
  final String answer;

  const _CupertinoFaqItem({required this.question, required this.answer});

  @override
  State<_CupertinoFaqItem> createState() => _CupertinoFaqItemState();
}

class _CupertinoFaqItemState extends State<_CupertinoFaqItem> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          CupertinoButton(
            padding: const EdgeInsets.all(20),
            onPressed: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.question,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 15, 
                      color: CupertinoColors.white
                    ),
                  ),
                ),
                Icon(
                  _isExpanded ? CupertinoIcons.chevron_up : CupertinoIcons.chevron_down,
                  color: _isExpanded ? const Color(0xFF00E5FF) : CupertinoColors.systemGrey,
                ),
              ],
            ),
          ),
          if (_isExpanded)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A).withOpacity(0.5),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20), 
                  bottomRight: Radius.circular(20)
                ),
              ),
              child: Text(
                widget.answer, 
                style: const TextStyle(
                  color: CupertinoColors.systemGrey4, 
                  height: 1.6
                )
              ),
            ),
        ],
      ),
    );
  }
}