
import 'package:path/path.dart' ;
import 'package:sqflite/sqflite.dart';
import 'package:sql/model/model.dart';



class DataBaseHelper {
  static final DataBaseHelper instance = DataBaseHelper._instance();
  static Database? _database;

  DataBaseHelper._instance();

  Future<Database> get db async {
    _database ??= await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'task.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
}

 Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE task (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        task TEXT,
        description TEXT
      )
    ''');
  }

   Future<int> insertTask(Model model) async {
    Database db = await instance.db;
    return await db.insert( 'task',model.toMap());
  }

  Future<List<Map<String, dynamic>>> queryAllUsers() async {
    Database db = await instance.db;
    return await db.query('task');
  }

  Future<int> updateTask(Model model) async {
    Database db = await instance.db;
    return await db.update('task',
     model.toMap(),
      where: 'id = ?',
       whereArgs: [model.id]);
  }

  Future<int> deleteTask(int id) async {
    Database db = await instance.db;
    return await db.delete('task',
     where: 'id = ?',
      whereArgs: [id]);
  }

  Future<List<Model>> getTask() async{
    Database db = await instance.db;
    List<Map<String,dynamic>> task=await db.query('task');
    List<Model> listModel =  task.map((e){
        return Model.fromjson(e);
    }).toList();
    return listModel;
  }

}

