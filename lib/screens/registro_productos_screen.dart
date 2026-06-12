import 'package:flutter/cupertino.dart';

class RegistroProductosScreen extends StatelessWidget {
  const RegistroProductosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'REGISTRO DE PRODUCTOS',
          style: TextStyle(
            color: Color(0xFF00E5FF),
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
            fontSize: 16,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CupertinoTextField(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                placeholder: 'Nombre del producto',
                placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 16.0),
                  child: Icon(CupertinoIcons.cube_box, color: Color(0xFF00E5FF)),
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(15),
                ),
                style: const TextStyle(color: CupertinoColors.white),
              ),
              const SizedBox(height: 100),
              CupertinoTextField(
                keyboardType: TextInputType.number,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                placeholder: 'Precio',
                placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 16.0),
                  child: Icon(CupertinoIcons.money_dollar, color: Color(0xFF00E5FF)),
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(15),
                ),
                style: const TextStyle(color: CupertinoColors.white),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  borderRadius: BorderRadius.circular(15),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      'GUARDAR',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}