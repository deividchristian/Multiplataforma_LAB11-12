import 'package:flutter/cupertino.dart';
import 'package:seccion_a_app/screens/menu_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF0F172A),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'LOGIN',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: CupertinoColors.white,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 40),
                CupertinoTextField(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  placeholder: 'Email',
                  placeholderStyle: const TextStyle(color: CupertinoColors.systemGrey),
                  prefix: const Padding(
                    padding: EdgeInsets.only(left: 16.0),
                    child: Icon(CupertinoIcons.mail, color: Color(0xFF00E5FF)),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  style: const TextStyle(color: CupertinoColors.white),
                ),
                const SizedBox(height: 20),
                CupertinoTextField(
                  obscureText: true,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  placeholder: 'Password',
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
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton.filled(
                    borderRadius: BorderRadius.circular(15),
                    onPressed: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(builder: (context) => const MenuScreen()),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        'LOGIN',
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
      ),
    );
  }
}