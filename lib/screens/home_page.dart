import 'package:flutter/material.dart';
import '../widgets/background_icons.dart';
import '../services/hive_service.dart';
import '../services/api_service.dart';
import 'home_books_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userName = '';
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    setState(() {
      userName = HiveService.getUserName();
      isLoggedIn = HiveService.hasUserData();
    });
  }

  void _logout() {
    HiveService.clearUserData();
    setState(() {
      userName = '';
      isLoggedIn = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sesión cerrada'),
        backgroundColor: Color(0xFFB5838D),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Stack(
        children: [
          BookBackgroundIcons(),
          SafeArea(
            child: Column(
              children: [
                // Header "Login / Sign up"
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
                // Main content
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // App name and tagline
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
                      // Saludo personalizado si hay usuario logueado
                      if (isLoggedIn) ...[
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
                        // Botón de logout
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
                      ],
                      SizedBox(height: isLoggedIn ? 40 : 60),
                      // Login button (solo mostrar si no está logueado)
                      if (!isLoggedIn) ...[
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(horizontal: 40),
                          child: ElevatedButton(
                            onPressed: () => Navigator.pushNamed(context, '/login'),
                            child: Text(
                              'Log in',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        // Sign up button (solo mostrar si no está logueado)
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(horizontal: 40),
                          child: OutlinedButton(
                            onPressed: () => Navigator.pushNamed(context, '/signup'),
                            child: Text(
                              'Sign up',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFB5838D),
                              ),
                            ),
                          ),
                        ),
                      ],
                      // Botón para ir a la segunda página (HomeBooksPage)
                      if (isLoggedIn) ...[
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.symmetric(horizontal: 40),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushReplacementNamed(context, '/main', arguments: 0); // 0 para HomeBooksPage
                            },
                            child: Text(
                              'Ir a la página principal',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                      SizedBox(height: 80),
                      // Illustration - Person reading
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
