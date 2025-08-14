import 'package:flutter/material.dart';

class SeleccionarListaPage extends StatefulWidget {
  final Map<String, dynamic> libroData;
  
  const SeleccionarListaPage({super.key, required this.libroData});
  
  @override
  State<SeleccionarListaPage> createState() => _SeleccionarListaPageState();
}

class _SeleccionarListaPageState extends State<SeleccionarListaPage> {
  String _listaSeleccionada = 'Por leer';
  int _calificacion = 0;
  final TextEditingController _comentariosController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header rosa
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
              bottom: 16,
              left: 20,
              right: 20,
            ),
            decoration: BoxDecoration(
              color: Color(0xFFB5838D),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.arrow_back, color: Colors.white),
                ),
                Expanded(
                  child: Text(
                    'Seleccionar lista',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: 48), // Para balancear el layout
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Información del libro
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Libro a agregar:',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          widget.libroData['titulo'] ?? 'Sin título',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB5838D),
                          ),
                        ),
                        if (widget.libroData['autor'] != null && widget.libroData['autor'].isNotEmpty)
                          Text(
                            'por ${widget.libroData['autor']}',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 32),
                  
                  // Selección de lista
                  Text(
                    '¿En qué lista quieres agregar este libro?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 16),
                  
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        RadioListTile<String>(
                          title: Text(
                            'Por leer',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text('Libros que quieres leer'),
                          value: 'Por leer',
                          groupValue: _listaSeleccionada,
                          activeColor: Color(0xFFB5838D),
                          onChanged: (value) {
                            setState(() {
                              _listaSeleccionada = value!;
                              _calificacion = 0;
                            });
                          },
                        ),
                        Divider(height: 1),
                        RadioListTile<String>(
                          title: Text(
                            'Leyendo',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text('Libros que estás leyendo actualmente'),
                          value: 'Leyendo',
                          groupValue: _listaSeleccionada,
                          activeColor: Color(0xFFB5838D),
                          onChanged: (value) {
                            setState(() {
                              _listaSeleccionada = value!;
                              _calificacion = 0;
                            });
                          },
                        ),
                        Divider(height: 1),
                        RadioListTile<String>(
                          title: Text(
                            'Leído',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text('Libros que ya terminaste de leer'),
                          value: 'Leído',
                          groupValue: _listaSeleccionada,
                          activeColor: Color(0xFFB5838D),
                          onChanged: (value) {
                            setState(() {
                              _listaSeleccionada = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: 32),
                  
                  // Botón para continuar
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_listaSeleccionada == 'Leído') {
                          _mostrarDialogoCalificacion(context);
                        } else {
                          // Agregar directamente a la lista seleccionada
                          _agregarLibroALista();
                        }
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
                        'Agregar a la lista "$_listaSeleccionada"',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _mostrarDialogoCalificacion(BuildContext context) {
    int calificacionTemp = _calificacion;
    final TextEditingController comentariosTempController = TextEditingController(text: _comentariosController.text);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                children: [
                  Icon(Icons.star, color: Color(0xFFB5838D)),
                  const SizedBox(width: 8),
                  Text(
                    'Califica el libro',
                    style: TextStyle(
                      color: Color(0xFFB5838D),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              content: Container(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '¿Cómo calificarías este libro?',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Estrellas de calificación
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              calificacionTemp = index + 1;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Icon(
                              index < calificacionTemp 
                                  ? Icons.star 
                                  : Icons.star_border,
                              color: Color(0xFFB5838D),
                              size: 40,
                            ),
                          ),
                        );
                      }),
                    ),
                    
                    if (calificacionTemp > 0) ...[
                      const SizedBox(height: 8),
                      Text(
                        '$calificacionTemp de 5 estrellas',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFFB5838D),
                        ),
                      ),
                    ],
                    
                    const SizedBox(height: 24),
                    
                    // Campo de comentarios
                    TextField(
                      controller: comentariosTempController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Comentarios (opcional)',
                        hintText: 'Escribe tus comentarios sobre el libro...',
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
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'Cancelar',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Guardar calificación y comentarios
                    setState(() {
                      _calificacion = calificacionTemp;
                      _comentariosController.text = comentariosTempController.text;
                    });
                    
                    Navigator.of(context).pop();
                    
                    // Agregar libro con calificación
                    _agregarLibroALista();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFB5838D),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Guardar',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _agregarLibroALista() {
    // Mostrar mensaje de éxito
    String mensaje = 'Libro agregado a la lista "$_listaSeleccionada"';
    if (_listaSeleccionada == 'Leído' && _calificacion > 0) {
      mensaje += ' con calificación de $_calificacion estrellas';
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Color(0xFFB5838D),
        duration: Duration(seconds: 3),
      ),
    );
    
    // Navegar de vuelta a la página principal
    Navigator.of(context).pop();
  }
}

