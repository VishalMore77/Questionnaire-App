import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    String path = join(await getDatabasesPath(), 'questionnaire_v3.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE submissions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        questionnaireId TEXT NOT NULL,
        submissionDateTime TEXT NOT NULL,
        latitude REAL NOT NULL,
        longitude REAL NOT NULL,
        answers TEXT NOT NULL
      )
    ''');
  }

  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await database;
    return await db.insert('users', user);
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> insertSubmission(Map<String, dynamic> submission) async {
    final db = await database;
    return await db.insert('submissions', submission);
  }

  Future<List<Map<String, dynamic>>> getAllSubmissions() async {
    final db = await database;
    return await db.query('submissions', orderBy: 'submissionDateTime DESC');
  }

  Future<int> getSubmissionCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM submissions');
    return Sqflite.firstIntValue(result) ?? 0;
  }
}
