import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _userBoxName = 'userBox';
  static const String _emailKey = 'email';
  static const String _nameKey = 'name';

  // Abrir la caja de usuario
  static Future<void> openUserBox() async {
    await Hive.openBox(_userBoxName);
  }

  // Guardar datos del usuario
  static void saveUserData(String email, String name) {
    var box = Hive.box(_userBoxName);
    box.put(_emailKey, email);
    box.put(_nameKey, name);
  }

  // Obtener email del usuario
  static String getUserEmail() {
    var box = Hive.box(_userBoxName);
    return box.get(_emailKey, defaultValue: '');
  }

  // Obtener nombre del usuario
  static String getUserName() {
    var box = Hive.box(_userBoxName);
    return box.get(_nameKey, defaultValue: '');
  }

  // Verificar si hay un usuario guardado
  static bool hasUserData() {
    var box = Hive.box(_userBoxName);
    return box.get(_emailKey) != null && box.get(_nameKey) != null;
  }

  // Limpiar datos del usuario (logout)
  static void clearUserData() {
    var box = Hive.box(_userBoxName);
    box.clear();
  }
} 