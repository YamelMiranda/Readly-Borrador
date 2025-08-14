import 'package:flutter/material.dart';

class LibrosPage extends StatefulWidget {
  const LibrosPage({super.key});
  
  @override
  State<LibrosPage> createState() => _LibrosPageState();
}

class _LibrosPageState extends State<LibrosPage> {
  // Estados para controlar qué listas están expandidas
  bool _porLeerExpanded = false;
  bool _leyendoExpanded = false;
  bool _leidosExpanded = false;

  // Datos de ejemplo para las listas
  final List<Map<String, dynamic>> _porLeer = [
    {'titulo': 'El Señor de los Anillos', 'autor': 'J.R.R. Tolkien', 'genero': 'Fantasía'},
    {'titulo': '1984', 'autor': 'George Orwell', 'genero': 'Ciencia Ficción'},
  ];
  
  final List<Map<String, dynamic>> _leyendo = [
    {'titulo': 'Don Quijote', 'autor': 'Miguel de Cervantes', 'genero': 'Clásico'},
  ];
  
  final List<Map<String, dynamic>> _leidos = [
    {'titulo': 'Cien años de soledad', 'autor': 'Gabriel García Márquez', 'genero': 'Realismo Mágico', 'calificacion': 5},
    {'titulo': 'El Principito', 'autor': 'Antoine de Saint-Exupéry', 'genero': 'Ficción', 'calificacion': 4},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            child: Text(
              'Libros',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sección Por Leer
                  _buildListaDesplegable('Por leer', _porLeer, Icons.book_outlined, Color(0xFFB5838D), _porLeerExpanded, (value) {
                    setState(() {
                      _porLeerExpanded = value;
                    });
                  }),
                  SizedBox(height: 16),
                  
                  // Sección Leyendo
                  _buildListaDesplegable('Leyendo', _leyendo, Icons.menu_book, Color(0xFFD6A7B1), _leyendoExpanded, (value) {
                    setState(() {
                      _leyendoExpanded = value;
                    });
                  }),
                  SizedBox(height: 16),
                  
                  // Sección Leídos
                  _buildListaDesplegable('Leídos', _leidos, Icons.star, Color(0xFFB5838D), _leidosExpanded, (value) {
                    setState(() {
                      _leidosExpanded = value;
                    });
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListaDesplegable(String titulo, List<Map<String, dynamic>> libros, IconData icono, Color color, bool isExpanded, Function(bool) onExpandedChanged) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header de la sección (siempre visible)
          InkWell(
            onTap: () {
              onExpandedChanged(!isExpanded);
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(icono, color: color, size: 24),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      titulo,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ),
                  Text(
                    '${libros.length} libro${libros.length != 1 ? 's' : ''}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 8),
                  AnimatedRotation(
                    turns: isExpanded ? 0.25 : 0,
                    duration: Duration(milliseconds: 300),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: color,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Contenido desplegable
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            height: isExpanded ? null : 0,
            child: isExpanded ? _buildListaContenido(libros, color) : null,
          ),
        ],
      ),
    );
  }

  Widget _buildListaContenido(List<Map<String, dynamic>> libros, Color color) {
    if (libros.isEmpty) {
      return Container(
        padding: EdgeInsets.all(32),
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.book_outlined,
                size: 48,
                color: Colors.grey[400],
              ),
              SizedBox(height: 8),
              Text(
                'No hay libros en esta lista',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: libros.length,
      itemBuilder: (context, index) {
        final libro = libros[index];
        return _buildLibroCard(libro, color);
      },
    );
  }

  Widget _buildLibroCard(Map<String, dynamic> libro, Color color) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 70,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.book,
            color: color,
            size: 24,
          ),
        ),
        title: Text(
          libro['titulo'] ?? 'Sin título',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 4),
            Text(
              libro['autor'] ?? 'Autor desconocido',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            SizedBox(height: 2),
            Text(
              libro['genero'] ?? 'Sin género',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 12,
              ),
            ),
            if (libro['calificacion'] != null) ...[
              SizedBox(height: 4),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < libro['calificacion'] ? Icons.star : Icons.star_border,
                    color: Color(0xFFB5838D),
                    size: 16,
                  );
                }),
              ),
            ],
          ],
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey[400],
          size: 16,
        ),
        onTap: () {
          // Aquí se puede agregar la navegación a los detalles del libro
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Detalles de: ${libro['titulo']}'),
              backgroundColor: color,
            ),
          );
        },
      ),
    );
  }
}
