import 'package:flutter/material.dart';

class LogrosPage extends StatefulWidget {
  const LogrosPage({super.key});
  
  @override
  State<LogrosPage> createState() => _LogrosPageState();
}

class _LogrosPageState extends State<LogrosPage> {
  // Datos de ejemplo para las estadísticas mensuales
  final Map<String, int> _librosPorMes = {
    'Enero': 3,
    'Febrero': 2,
    'Marzo': 4,
    'Abril': 1,
    'Mayo': 5,
    'Junio': 2,
    'Julio': 3,
    'Agosto': 4,
    'Septiembre': 2,
    'Octubre': 3,
    'Noviembre': 1,
    'Diciembre': 0,
  };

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
              'Logros',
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
                  // Resumen del año
                  _buildResumenAnual(),
                  SizedBox(height: 24),
                  
                  // Estadísticas mensuales
                  _buildEstadisticasMensuales(),
                  SizedBox(height: 24),
                  
                  // Logros especiales
                  _buildLogrosEspeciales(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResumenAnual() {
    int totalLibros = _librosPorMes.values.reduce((a, b) => a + b);
    double promedio = totalLibros / 12;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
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
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFFB5838D).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.emoji_events,
                  color: Color(0xFFB5838D),
                  size: 32,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resumen del Año',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB5838D),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '¡Excelente trabajo!',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildEstadisticaCard(
                  'Total Libros',
                  '$totalLibros',
                  Icons.book,
                  Color(0xFFB5838D),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: _buildEstadisticaCard(
                  'Promedio/Mes',
                  '${promedio.toStringAsFixed(1)}',
                  Icons.trending_up,
                  Color(0xFFD6A7B1),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstadisticaCard(String titulo, String valor, IconData icono, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icono, color: color, size: 24),
          SizedBox(height: 8),
          Text(
            valor,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 4),
          Text(
            titulo,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEstadisticasMensuales() {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFB5838D).withValues(alpha: 0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.bar_chart, color: Color(0xFFB5838D), size: 24),
                SizedBox(width: 12),
                Text(
                  'Libros por Mes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB5838D),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: _librosPorMes.entries.map((entry) {
                return _buildMesCard(entry.key, entry.value);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMesCard(String mes, int cantidad) {
    double porcentaje = cantidad / 5; // Máximo 5 libros por mes como referencia
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                mes,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              Text(
                '$cantidad libro${cantidad != 1 ? 's' : ''}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFFB5838D),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: porcentaje.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFFB5838D),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogrosEspeciales() {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFFB5838D).withValues(alpha: 0.1),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.star, color: Color(0xFFB5838D), size: 24),
                SizedBox(width: 12),
                Text(
                  'Logros Especiales',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB5838D),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                _buildLogroCard(
                  'Lector Ávido',
                  'Leíste 5 libros en un mes',
                  Icons.local_fire_department,
                  Color(0xFFFF6B35),
                  true,
                ),
                SizedBox(height: 12),
                _buildLogroCard(
                  'Consistencia',
                  '3 meses consecutivos leyendo',
                  Icons.trending_up,
                  Color(0xFF4CAF50),
                  true,
                ),
                SizedBox(height: 12),
                _buildLogroCard(
                  'Explorador',
                  'Leyó 3 géneros diferentes',
                  Icons.explore,
                  Color(0xFF2196F3),
                  false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogroCard(String titulo, String descripcion, IconData icono, Color color, bool completado) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: completado ? color.withValues(alpha: 0.1) : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: completado ? color : Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: completado ? color : Colors.grey[400],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              completado ? icono : Icons.lock,
              color: Colors.white,
              size: 20,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: completado ? color : Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  descripcion,
                  style: TextStyle(
                    fontSize: 14,
                    color: completado ? color.withValues(alpha: 0.8) : Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          if (completado)
            Icon(
              Icons.check_circle,
              color: color,
              size: 24,
            ),
        ],
      ),
    );
  }
}

