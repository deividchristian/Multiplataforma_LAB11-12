import 'package:flutter/cupertino.dart';
import 'package:seccion_a_app/screens/registro_productos_screen.dart';

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'Items',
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
            _buildCupertinoListItem(
              context,
              'Item 1',
              onTap: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => const RegistroProductosScreen(),
                  ),
                );
              },
            ),
            _buildCupertinoListItem(context, 'Item 2'),
            _buildCupertinoListItem(context, 'Item 3'),
            _buildCupertinoListItem(context, 'Item 4'),
          ],
        ),
      ),
    );
  }

  // Método auxiliar para construir los items estilo Cupertino
  Widget _buildCupertinoListItem(BuildContext context, String title, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(15),
      ),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: CupertinoColors.white, 
                fontSize: 16
              ),
            ),
            if (onTap != null)
              const Icon(
                CupertinoIcons.chevron_right, 
                color: CupertinoColors.systemGrey, 
                size: 20
              ),
          ],
        ),
      ),
    );
  }
}