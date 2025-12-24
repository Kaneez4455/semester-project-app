import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'donor_model.dart'; // your Donor model

class DatabaseHelper {
  // Singleton
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // Get database or initialize if null
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('donors.db');
    return _database!;
  }

  // Initialize database
  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Create table
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE donors (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        bloodGroup TEXT,
        city TEXT,
        phone TEXT
      )
    ''');
  }

  // Insert a donor
  Future<int> insertDonor(Donor donor) async {
    final db = await instance.database;
    return await db.insert('donors', donor.toMap());
  }

  // Search donors by blood group and city
  Future<List<Map<String, dynamic>>> searchDonors(String blood, String city) async {
    final db = await instance.database;
    return await db.query(
      'donors',
      where: 'LOWER(bloodGroup) = ? AND LOWER(city) = ?',
      whereArgs: [blood.toLowerCase(), city.toLowerCase()],
    );
  }
}
