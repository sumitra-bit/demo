import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ChecklistDatabase {
  static final ChecklistDatabase instance =
      ChecklistDatabase._init(); //PRIVATE CONSTRUCTOR
  static Database? _database;

  ChecklistDatabase._init();
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('checklists.db'); //PERMANENT STORAGE FILE
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, fileName); //PATH KO SET KARNE KE LIYE
    return await openDatabase(path, version: 2, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('DROP TABLE IF EXISTS checklists');
    await db.execute('''
       CREATE TABLE checklists(id INTEGER PRIMARY KEY AUTOINCREMENT,tasks TEXT ,
         isChecked INTEGER DEFAULT 0 )''');
  }

  Future<List<Map<String, dynamic>>> getChecklist() async {
    final db = await instance.database;
    return await db.query('checklists');
  }

  Future<int> insertChecklist(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('checklists', row);
  }

  Future<int> updateCheckbox(int id, int isChecked) async {
    final db = await instance.database;
    return await db.update(
      'checklists',
      {'isChecked': isChecked},
      where: 'id =?',
      whereArgs: [id],
    );
  }
}
