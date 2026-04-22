import 'package:sqflite/sqflite.dart' as sqflite;
import 'package:path/path.dart';

class NotesDatabase {
  static final NotesDatabase instance = NotesDatabase._init();

  NotesDatabase._init();

  static sqflite.Database? _database;

  Future<sqflite.Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('notes.db');
    return _database!;
  }

  Future<sqflite.Database> _initDB(String filepath) async {
    final dpPath = await sqflite.getDatabasesPath();
    final path = join(dpPath, filepath);

    return await sqflite.openDatabase(
      path,
      version: 3,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(sqflite.Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        date TEXT NOT NULL,
        color INTEGER NOT NULL DEFAULT 0
      )
      ''');
  }

  Future _upgradeDB(sqflite.Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 3) {
      
      await db.execute('''
        CREATE TABLE notes_new(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          description TEXT NOT NULL DEFAULT "",
          date TEXT NOT NULL,
          color INTEGER NOT NULL DEFAULT 0
        )
      ''');

      
      final columns = await db.rawQuery('PRAGMA table_info(notes)');
      final hasContent = columns.any((c) => c['name'] == 'content');
      final hasDescription = columns.any((c) => c['name'] == 'description');

      if (hasContent) {
        await db.execute(
          'INSERT INTO notes_new (id, title, description, date, color) '
          'SELECT id, title, content, date, color FROM notes',
        );
      } else if (hasDescription) {
        await db.execute(
          'INSERT INTO notes_new (id, title, description, date, color) '
          'SELECT id, title, description, date, color FROM notes',
        );
      } else {
        await db.execute(
          'INSERT INTO notes_new (id, title, date, color) '
          'SELECT id, title, date, color FROM notes',
        );
      }

      await db.execute('DROP TABLE notes');
      await db.execute('ALTER TABLE notes_new RENAME TO notes');
    }
  }

  Future<int> addNote(
    String title,
    String description,
    String date,
    int color,
  ) async {
    final db = await instance.database;

    return await db.insert('notes', {
      'title': title,
      'description': description,
      'date': date,
      'color': color,
    });
  }

  Future<List<Map<String, dynamic>>> getNotes() async {
    final db = await instance.database;

    return await db.query('notes', orderBy: 'date DESC');
  }

  Future<int> updateNote(
    int id,
    String title,
    String description,
    String date,
    int color,
  ) async {
    final db = await instance.database;

    return await db.update(
      'notes',
      {'title': title, 'description': description, 'date': date, 'color': color},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteNote(int id) async {
    final db = await instance.database;

    return await db.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
