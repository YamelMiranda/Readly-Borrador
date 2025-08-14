import 'package:flutter/material.dart';
import 'seleccionar_lista_page.dart';

class AgregarLibroPage extends StatefulWidget {
  const AgregarLibroPage({super.key});
  
  @override
  State<AgregarLibroPage> createState() => _AgregarLibroPageState();
}

class _AgregarLibroPageState extends State<AgregarLibroPage> {
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _autorController = TextEditingController();
  final TextEditingController _generoController = TextEditingController();
  final TextEditingController _anioController = TextEditingController();
  final TextEditingController _isbnController = TextEditingController();
  final TextEditingController _descripcionController = TextEditingController();
  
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
              'Agregar libro',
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  
                  // Ícono grande de +
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey[300]!, width: 2, style: BorderStyle.solid),
                    ),
                    child: Icon(
                      Icons.add,
                      size: 60,
                      color: Color(0xFFB5838D),
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Campos del formulario
                  _buildTextField('Título del libro', Icons.book, controller: _tituloController),
                  const SizedBox(height: 16),
                  
                  _buildTextField('Autor', Icons.person, controller: _autorController),
                  const SizedBox(height: 16),
                  
                  _buildTextField('Género', Icons.category, controller: _generoController),
                  const SizedBox(height: 16),
                  
                  _buildTextField('Año de publicación', Icons.calendar_today, controller: _anioController),
                  const SizedBox(height: 16),
                  
                  _buildTextField('ISBN (opcional)', Icons.numbers, controller: _isbnController),
                  const SizedBox(height: 16),
                  
                  _buildTextField('Descripción', Icons.description, maxLines: 4, controller: _descripcionController),
                  const SizedBox(height: 30),
                  
                  // Botones de acción
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _limpiarFormulario();
                          },
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Color(0xFFB5838D)),
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Limpiar',
                            style: TextStyle(
                              color: Color(0xFFB5838D),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _agregarLibro();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFB5838D),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Agregar libro',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTextField(String label, IconData icon, {int maxLines = 1, TextEditingController? controller}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Color(0xFFB5838D)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Color(0xFFB5838D), width: 2),
        ),
        labelStyle: TextStyle(color: Colors.grey[600]),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }

  void _limpiarFormulario() {
    setState(() {
      _tituloController.clear();
      _autorController.clear();
      _generoController.clear();
      _anioController.clear();
      _isbnController.clear();
      _descripcionController.clear();
    });
  }

  void _agregarLibro() {
    // Validar que al menos el título esté lleno
    if (_tituloController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Por favor, ingresa al menos el título del libro'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Crear el mapa con los datos del libro
    Map<String, dynamic> libroData = {
      'titulo': _tituloController.text.trim(),
      'autor': _autorController.text.trim(),
      'genero': _generoController.text.trim(),
      'anio': _anioController.text.trim(),
      'isbn': _isbnController.text.trim(),
      'descripcion': _descripcionController.text.trim(),
    };

    // Navegar a la página de selección de lista
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SeleccionarListaPage(libroData: libroData),
      ),
    );
  }
}
