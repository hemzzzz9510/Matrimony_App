// lib/dbHelper.dart
import 'package:project_129/user.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  // Singleton (optional)
  DBHelper._();
  static final DBHelper instance = DBHelper._();

  Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'userinfo.db');

    return openDatabase(
      path,
      version: 2, // bump version to 2 (adds IsFav)
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE User (
            UserID INTEGER PRIMARY KEY AUTOINCREMENT,
            FirstName TEXT,
            LastName TEXT,
            Email TEXT,
            Mobile TEXT,
            DOB TEXT,
            City TEXT,
            Gender TEXT,
            Hobbies TEXT,
            Password TEXT,
            IsFav INTEGER DEFAULT 0
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE User ADD COLUMN IsFav INTEGER DEFAULT 0');
        }
      },
    );
  }

  Future<Database> get database async => await initDatabase();

  Future<int> insertUser(User user) async {
    final db = await database;
    return await db.insert('User', user.toMap());
  }

  Future<int> updateUser(User user) async {
    final db = await database;
    return await db.update('User', user.toMap(), where: 'UserID = ?', whereArgs: [user.UserID]);
  }

  Future<int> updateUserFav(int userId, bool isFav) async {
    final db = await database;
    return await db.update('User', {'IsFav': isFav ? 1 : 0}, where: 'UserID = ?', whereArgs: [userId]);
  }

  Future<int> deleteUser(int userId) async {
    final db = await database;
    return await db.delete('User', where: 'UserID = ?', whereArgs: [userId]);
  }

  Future<List<User>> getAllUser() async {
    final db = await database;
    final rows = await db.query('User', orderBy: 'UserID DESC');
    return rows.map((r) => User.fromMap(r)).toList();
  }

  Future<List<User>> getFavoriteUsers() async {
    final db = await database;
    final rows = await db.query('User', where: 'IsFav = ?', whereArgs: [1], orderBy: 'UserID DESC');
    return rows.map((r) => User.fromMap(r)).toList();
  }
}
