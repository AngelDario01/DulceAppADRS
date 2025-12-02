import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'usuarios.dart';

class DB {
  static Future<Database> _openDB() async {
    return openDatabase(
      join(await getDatabasesPath(), 'registro.db'),
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE registro (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT,
            apellidos TEXT,
            fechaNacimiento TEXT,
            telefono TEXT,
            correo TEXT
          )
          ''');
      },
      version: 1,
    );
  }

  // Insertar nuevo registro
  static Future<int> insert(Registro registro) async {
    Database database = await _openDB();
    return await database.insert("registro", registro.toMap());
  }

  // Eliminar un registro
  static Future<int> delete(Registro registro) async {
    Database database = await _openDB();
    return await database.delete(
      "registro",
      where: "id = ?",
      whereArgs: [registro.id],
    );
  }

  // Actualizar un registro
  static Future<int> update(Registro registro) async {
    Database database = await _openDB();
    return await database.update(
      "registro",
      registro.toMap(),
      where: "id = ?",
      whereArgs: [registro.id],
    );
  }

  // Consultar registros
  static Future<List<Registro>> getRegistros() async {
    Database database = await _openDB();
    final List<Map<String, dynamic>> registrosMap = await database.query(
      "registro",
    );

    return List.generate(
      registrosMap.length,
      (i) => Registro(
        id: registrosMap[i]['id'],
        nombre: registrosMap[i]['nombre'],
        apellidos: registrosMap[i]['apellidos'],
        fechaNacimiento: registrosMap[i]['fechaNacimiento'],
        telefono: registrosMap[i]['telefono'],
        correo: registrosMap[i]['correo'],
      ),
    );
  }
}
