import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'fitlife.db');
    return openDatabase(
      path,
      version: 2, 
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE workouts (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            type TEXT,
            duration INTEGER,
            calories INTEGER,
            date TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE workouts ADD COLUMN date TEXT');
        }
      },
    );
  }

  static Future<int> insertWorkout(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('workouts', data); 
  }

  static Future<List<Map<String, dynamic>>> getWorkouts() async {
    final db = await database;
    return await db.query('workouts', orderBy: 'id DESC');
  }

  static Future<int> updateWorkout(int id, Map<String, dynamic> data) async {
    final db = await database;
    return await db.update(
      'workouts',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> deleteWorkout(int id) async {
    final db = await database;
    return await db.delete(
      'workouts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}