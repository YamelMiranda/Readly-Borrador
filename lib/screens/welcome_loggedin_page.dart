import 'package:flutter/material.dart';
import '../widgets/background_icons.dart';
import '../services/hive_service.dart';

class WelcomeLoggedInPage extends StatefulWidget {
  @override
  _WelcomeLoggedInPageState createState() => _WelcomeLoggedInPageState();
}

class _WelcomeLoggedInPageState extends State<WelcomeLoggedInPage> {
  String userName = '';

  @override
  void initState() {
    super.initState();
    userName = HiveService.getUserName();
  }

  void _logout() {
    HiveService.clearUserData();
    setState(() {
      userName = '';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sesión cerrada'),
        backgroundColor: Color(0xFFB5838D),
      ),
    );
    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
  }

  void _goToMainPage() {
    Navigator.pushNamed(context, '/main');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BookBackgroundIcons(),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: 24, top: 16),
                    child: Text(
                      'Login / Sign up',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6B7280),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Readly',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFB5838D),
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Your book library',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF6B7280),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: Color(0xFFB5838D).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Color(0xFFB5838D)),
                        ),
                        child: Text(
                          '¡Hola, $userName!',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFB5838D),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      TextButton(
                        onPressed: _logout,
                        child: Text(
                          'Cerrar sesión',
                          style: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 14,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _goToMainPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Color(0xFFB5838D),
                          side: BorderSide(color: Color(0xFFB5838D), width: 3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          elevation: 0,
                        ),
                        child: Text(
                          'Ir a página principal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFB5838D),
                          ),
                        ),
                      ),
                      SizedBox(height: 60),
                      Image.asset(
                        'assets/images/niña-leyendo.png',
                        height: 160,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 