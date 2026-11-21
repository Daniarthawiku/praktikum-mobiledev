import 'package:sqflite/sqflite.dart' as sql;
import 'package:path/path.dart' as path;

class DBHelper {
  static Future<void> createTable(sql.Database database) async {
    await database.execute('''
      CREATE TABLE items(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT NOT NULL,
        description TEXT,
        createdAt TIMESTAMP NOT NULL DEFAULT (datetime('now', 'localtime'))
      )
    ''');
  }

  static Future<sql.Database> db() async {
    final dbPath = await sql.getDatabasesPath();
    return sql.openDatabase(
      path.join(dbPath, 'tp_mod11.db'),
      version: 1,
      onCreate: (sql.Database database, int version) async {
        await createTable(database);
      },
    );
  }

  static Future<int> addItem(String title, String description) async {
    final database = await DBHelper.db();
    final data = {
      'title': title,
      'description': description,
    };
    return await database.insert(
      'items',
      data,
      conflictAlgorithm: sql.ConflictAlgorithm.replace,
    );
  }

  static Future<List<Map<String, dynamic>>> readItem() async {
    final database = await DBHelper.db();
    return database.query('items', orderBy: 'id DESC');
  }
}