import 'package:flutter/cupertino.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color(0xFF0F172A),
        border: null,
        middle: Text(
          'MENU',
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
            _buildCupertinoMenuItem(context, 'Home', CupertinoIcons.home, onTap: () {}),
            _buildCupertinoMenuItem(context, 'Profile', CupertinoIcons.person, onTap: () {}),
            _buildCupertinoMenuItem(context, 'Settings', CupertinoIcons.settings, onTap: () {}),
            _buildCupertinoMenuItem(
              context, 
              'Logout', 
              CupertinoIcons.power, 
              isDestructive: true,
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCupertinoMenuItem(BuildContext context, String title, IconData icon, {required VoidCallback onTap, bool isDestructive = false}) {
    final color = isDestructive ? CupertinoColors.destructiveRed : CupertinoColors.white;
    final bgColor = isDestructive ? CupertinoColors.destructiveRed.withOpacity(0.1) : const Color(0xFF1E293B);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        onPressed: onTap,
        child: Row(
          children: [
            Icon(icon, color: isDestructive ? CupertinoColors.destructiveRed : const Color(0xFF00E5FF)),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: color, 
                  fontSize: 16,
                  fontWeight: isDestructive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
            const Icon(CupertinoIcons.chevron_right, color: CupertinoColors.systemGrey, size: 20),
          ],
        ),
      ),
    );
  }
}