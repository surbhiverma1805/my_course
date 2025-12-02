import 'dart:convert';

import 'package:my_course/exports/exports.dart';
import 'package:path/path.dart';

class LocalDbHelper {
  LocalDbHelper._privateConstructor();

  static final LocalDbHelper instance = LocalDbHelper._privateConstructor();

  static Database? _database;

  // ---------------- GET DATABASE ----------------
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  // ---------------- INIT DATABASE ----------------
  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), 'local_sync.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  // ---------------- CREATE TABLES ----------------
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE categories(
        id INTEGER PRIMARY KEY,
        name TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE courses(
        id TEXT PRIMARY KEY,
        title TEXT,
        description TEXT,
        category_name TEXT,
        category_id TEXT,
        lessons INTEGER,
        score INTEGER,
        isSynced INTEGER DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE pending(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        action TEXT,       -- 'add' | 'edit' | 'delete'
        payload TEXT,      -- json-encoded object (for add/edit/delete)
        createdAt INTEGER
      )
    ''');
  }

  // --------------------
  // Category helpers
  // --------------------
  Future<void> clearCategories() async {
    final db = await database;
    await db.delete('categories');
  }

  Future<void> insertCategories(List<Map<String, dynamic>> cats) async {
    final db = await database;
    final batch = db.batch();
    for (final c in cats) {
      batch.insert('categories', c, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    final db = await database;
    return await db.query('categories');
  }

  // --------------------
  // Course helpers
  // --------------------
  Future<void> clearCourses() async {
    final db = await database;
    await db.delete('courses');
  }

  Future<void> insertOrReplaceCourses(List<Map<String, dynamic>> list) async {
    final db = await database;
    final batch = db.batch();
    for (final c in list) {
      batch.insert('courses', c, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }

  Future<void> insertCourse(Map<String, dynamic> course) async {
    final db = await database;
    await db.insert('courses', course, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> getAllCourses() async {
    final db = await database;
    return await db.query('courses', orderBy: 'title COLLATE NOCASE');
  }

  Future<int> updateCourse(String id, Map<String, dynamic> values) async {
    final db = await database;
    return await db.update('courses', values, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteCourse(String id) async {
    final db = await database;
    return await db.delete('courses', where: 'id = ?', whereArgs: [id]);
  }

  // --------------------
  // Pending queue
  // --------------------
  Future<int> addPending(String action, Map<String, dynamic> payload) async {
    final db = await database;
    return await db.insert('pending', {
      'action': action,
      'payload': jsonEncode(payload),
      'createdAt': DateTime.now().millisecondsSinceEpoch
    });
  }

  Future<List<Map<String, dynamic>>> getPending() async {
    final db = await database;
    final rows = await db.query('pending', orderBy: 'createdAt ASC');
    return rows.map((r) {
      return {
        'id': r['id'],
        'action': r['action'],
        'payload': jsonDecode(r['payload'] as String)
      };
    }).toList();
  }

  Future<int> deletePending(int id) async {
    final db = await database;
    return await db.delete('pending', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearPending() async {
    final db = await database;
    await db.delete('pending');
  }

/*  // =======================================================
  // ----------------------- COURSES ------------------------
  // =======================================================

  Future<int> insertCourses(Map<String, dynamic> course) async {
    final db = await database;
    return await db.insert(
      'courses',
      course,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> updateCourse(Map<String, dynamic> course) async {
    final db = await database;
    return await db.update(
      'courses',
      course,
      where: "id = ?",
      whereArgs: [course["id"]],
    );
  }

  Future<int> deleteCourse(String id) async {
    final db = await database;
    return await db.delete('courses', where: "id = ?", whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> getAllCourses() async {
    final db = await database;
    return await db.query('courses');
  }

  // Delete all courses (used during sync)
  Future<void> clearCourses() async {
    final db = await database;
    await db.delete("courses");
  }

  // =======================================================
  // -------------------- PENDING QUEUE --------------------
  // =======================================================

  Future<int> insertPending(String action, Map<String, dynamic> data) async {
    final db = await database;

    return await db.insert('pending', {
      'action': action,
      'data': jsonEncode(data),
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<List<Map<String, dynamic>>> getPending() async {
    final db = await database;
    final rows = await db.query('pendind', orderBy: 'timestamp ASC');

    return rows.map((e) {
      return {
        "id": e['id'],
        "action": e['action'],
        "data": jsonDecode(e['data'] as String),
      };
    }).toList();
  }

  Future<int> deletePending(int id) async {
    final db = await database;
    return await db.delete('pending', where: "id = ?", whereArgs: [id]);
  }*/
}
