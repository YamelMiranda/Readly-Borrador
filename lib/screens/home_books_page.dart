import 'package:flutter/material.dart';
import 'configuracion_page.dart';

class HomeBooksPage extends StatefulWidget {
  @override
  _HomeBooksPageState createState() => _HomeBooksPageState();
}

class _HomeBooksPageState extends State<HomeBooksPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ConfiguracionPage()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFD6A7B1),
              ),
              child: Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: Icon(Icons.logout, color: Color(0xFFB5838D)),
              title: Text('Cerrar sesión'),
              onTap: () {
                Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[50],
      body: Column(
        children: [
          // Header rosa que sube hasta arriba
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
              bottom: 16,
              left: 20,
              right: 20,
            ),
            decoration: BoxDecoration(
              color: Color(0xFFB5838D), // Color rosa correcto
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Readly',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    // Función para buscar
                  },
                  icon: Icon(
                    Icons.search,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
          // Contenido mejorado debajo del header
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Sección My books mejorada
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.book, color: Color(0xFFD6A7B1), size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'My books',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF2D3748),
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                // Navegar a la vista completa de My books
                              },
                              child: Text(
                                'Ver todos',
                                style: TextStyle(
                                  color: Color(0xFFB5838D),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Flexible(child: _bookCardVertical('The Hobbit', 'J. R. R. Tolkien', 'assets/images/libro.png')),
                            Flexible(child: _bookCardVertical('Catching Fire', 'Suzanne Collins', 'assets/images/libro-abierto.png')),
                            Flexible(child: _bookCardVertical('A Man Called Ove', 'Fredrik Backman', 'assets/images/libro.png')),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  // Sección Wishlist mejorada
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.favorite_border, color: Color(0xFFD6A7B1), size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Wishlist',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF2D3748),
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                // Navegar a la vista completa de Wishlist
                              },
                              child: Text(
                                'Ver todos',
                                style: TextStyle(
                                  color: Color(0xFFB5838D),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Flexible(child: _bookCardVertical('Bridge of Clay', 'Markus Zusak', 'assets/images/libro-abierto.png')),
                            Flexible(child: _bookCardVertical('The Borgias', 'Christopher Hibbert', 'assets/images/libro.png')),
                            Flexible(child: _bookCardVertical('The Warehouse', 'Anthony Horowitz', 'assets/images/libro-abierto.png')),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  // Sección Recomendaciones para ti
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.lightbulb_outline, color: Color(0xFFB5838D), size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Recomendaciones',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF2D3748),
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                // Navegar a la vista completa de Recomendaciones
                              },
                              child: Text(
                                'Ver todos',
                                style: TextStyle(
                                  color: Color(0xFFB5838D),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Flexible(child: _bookCardVertical('El Aleph', 'Jorge Luis Borges', 'assets/images/libro.png')),
                            Flexible(child: _bookCardVertical('Pedro Páramo', 'Juan Rulfo', 'assets/images/libro-abierto.png')),
                            Flexible(child: _bookCardVertical('Rayuela', 'Julio Cortázar', 'assets/images/libro.png')),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  // Sección Libros Trending
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.trending_up, color: Color(0xFFB5838D), size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Libros Trending',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF2D3748),
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                // Navegar a la vista completa de Trending
                              },
                              child: Text(
                                'Ver todos',
                                style: TextStyle(
                                  color: Color(0xFFB5838D),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Flexible(child: _bookCardVertical('Dune', 'Frank Herbert', 'assets/images/libro-abierto.png')),
                            Flexible(child: _bookCardVertical('The Midnight Library', 'Matt Haig', 'assets/images/libro.png')),
                            Flexible(child: _bookCardVertical('Klara and the Sun', 'Kazuo Ishiguro', 'assets/images/libro-abierto.png')),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20), // Espacio extra al final para evitar que se corte
                ],
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar eliminado para evitar duplicidad
    );
  }

  Widget _bookCard(String title, String author, String imagePath) {
    return Container(
      width: 90,
      margin: EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80,
            width: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
          ),
          SizedBox(height: 4),
          Text(title, style: TextStyle(color: Color(0xFF6B7280), fontWeight: FontWeight.w600, fontSize: 12)),
          Text(author, style: TextStyle(color: Color(0xFF6B7280), fontSize: 10)),
        ],
      ),
    );
  }

  Widget _bookCardVertical(String title, String author, String imagePath) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        children: [
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Color(0xFFD6A7B1).withValues(alpha: 0.1),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 12,
              color: Color(0xFF2D3748),
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 2),
          Text(
            author,
            style: TextStyle(
              fontSize: 10,
              color: Color(0xFF718096),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
} 