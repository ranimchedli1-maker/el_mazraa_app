import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/archive.dart';
import '../models/user.dart';

class DatabaseService {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'el_mazraa.db');
    return await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
            CREATE TABLE users (
              cin TEXT PRIMARY KEY,
              password TEXT
            )
          ''');
      await db.execute('''
            CREATE TABLE archives (
              barcode TEXT PRIMARY KEY,
              type TEXT,
              date TEXT,
              emplacement TEXT,
              classe TEXT
            )
          ''');
    });
  }

  Future<void> insertUser(User user) async {
    final db = await database;
    await db.insert('users', {'cin': user.cin, 'password': user.password});
  }

  Future<User?> login(String cin, String password) async {
    final db = await database;
    final res = await db.query('users',
        where: 'cin = ? AND password = ?', whereArgs: [cin, password]);
    if (res.isNotEmpty) {
      return User(cin: res.first['cin'] as String, password: res.first['password'] as String);
    }
    return null;
  }

  Future<void> insertArchive(Archive archive) async {
    final db = await database;
    await db.insert('archives', {
      'barcode': archive.barcode,
      'type': archive.type,
      'date': archive.date,
      'emplacement': archive.emplacement,
      'classe': archive.classe,
    });
  }
}