import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'package:mis_plantas_app/models/planta.dart';

class DatabaseHelper {
  // Constructor privado
  DatabaseHelper._internal();

  // Instancia única (Singleton)
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  // Obtener la base de datos
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();

    return _database!;
  }

  // Crear la base de datos
  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'plantas.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE plantas(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // ==========================
  // INSERTAR
  // ==========================

  Future<int> insertarPlanta(Planta planta) async {
    final db = await database;

    return await db.insert(
      'plantas',
      planta.toMap(),
    );
  }

  // ==========================
  // LISTAR
  // ==========================

  Future<List<Planta>> obtenerPlantas() async {
    final db = await database;
    final List<Map<String, dynamic>> mapas = await db.query(
      'plantas',
      orderBy: 'id DESC',
    );

    return List.generate(
      mapas.length,
      (index) => Planta.fromMap(mapas[index]),
    );
  }

  // ==========================
  // ELIMINAR
  // ==========================

  Future<void> eliminarPlanta(int id) async {
    final db = await database;

    await db.delete(
      'plantas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}