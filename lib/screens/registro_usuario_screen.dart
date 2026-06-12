import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors; // Solo usamos Colors para algunos grises si es necesario, pero usaremos CupertinoColors
import 'package:seccion_a_app/screens/menu_tareas_screen.dart';

class RegistroUsuarioScreen extends StatelessWidget {
  const RegistroUsuarioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null, // Quitamos el borde inferior para que se vea más limpio
      ),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Autenticación',
                  style: TextStyle(
                    fontSize: 32, 
                    fontWeight: FontWeight.bold, 
                    color: CupertinoColors.white
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Valida tus credenciales institucionales',
                  style: TextStyle(
                    fontSize: 16, 
                    color: CupertinoColors.systemGrey
                  ),
                ),
                const SizedBox(height: 40),
                
                // Input de Usuario
                CupertinoTextField(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  placeholder: 'Usuario / Código',
                  placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 16.0),
                    child: Icon(CupertinoIcons.person, color: Color(0xFF00E5FF)),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  style: const TextStyle(color: CupertinoColors.white),
                ),
                const SizedBox(height: 20),
                
                // Input de Contraseña
                CupertinoTextField(
                  obscureText: true,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  placeholder: 'Contraseña',
                  placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 16.0),
                    child: Icon(CupertinoIcons.lock, color: Color(0xFF00E5FF)),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  style: const TextStyle(color: CupertinoColors.white),
                ),
                const SizedBox(height: 50),
                
                // Botón de Ingreso
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: CupertinoButton.filled(
                    borderRadius: BorderRadius.circular(15),
                    onPressed: () {
                      Navigator.push(
                        context, 
                        CupertinoPageRoute(
                          builder: (context) => const MenuTareasScreen()
                        )
                      );
                    },
                    child: const Text(
                      'VERIFICAR E INGRESAR',
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        letterSpacing: 1, 
                        color: Color(0xFF0F172A)
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}