import 'package:flutter/cupertino.dart';
import 'package:seccion_a_app/screens/gestor_tareas_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Tecsup App',
      theme: const CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: Color(0xFF00E5FF),
        scaffoldBackgroundColor: Color(0xFF0F172A),
        barBackgroundColor: Color(0xFF0F172A),
      ),
      home: const GestorTareasScreen(),
    );
  }
}