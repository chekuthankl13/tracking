import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

 class TrackingDbHelper {
  static const _dbName = 'tracking.db';
  static const _dbVersion = 2;

  static final TrackingDbHelper instance = TrackingDbHelper._();
  TrackingDbHelper._();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE sessions(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        session_id TEXT,
        start_time TEXT,
        end_time TEXT,
        synced INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE locations(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        session_id TEXT,
        timestamp TEXT,
        latitude REAL,
        longitude REAL,
        accuracy REAL,
        altitude REAL,
        speed REAL,
        heading REAL,
        speed_accuracy REAL,
        altitude_accuracy REAL,
        heading_accuracy REAL,
        floor INTEGER,
        is_mocked INTEGER,
        provider TEXT,
        raw_json TEXT,
        synced INTEGER
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
        'ALTER TABLE locations ADD COLUMN speed_accuracy REAL',
      );
      await db.execute(
        'ALTER TABLE locations ADD COLUMN altitude_accuracy REAL',
      );
      await db.execute(
        'ALTER TABLE locations ADD COLUMN heading_accuracy REAL',
      );
      await db.execute('ALTER TABLE locations ADD COLUMN floor INTEGER');
      await db.execute(
        'ALTER TABLE locations ADD COLUMN is_mocked INTEGER',
      );
    }
  }
}