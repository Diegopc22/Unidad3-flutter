import 'dart:async';
import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';


class Databasehelper {
  static final Databasehelper _instancia = Databasehelper._internal();
  factory Databasehelper() => _instancia;

  Databasehelper._internal();

  Database? _database;

  Future<Database> get database async{
    if(_database !=null) return _database!;
    _database = await _initDB();
    return _database!;
  }
  Future<Database> _initDB() async{
    if(Platform.isWindows || Platform.isMacOS || Platform.isLinux){
      SqflitePlugin();
      databaseFactory = databaseFactoryFfi;
    }
    final dbpath = await databaseFactory.getDatabasesPath();
    final path = join(dbpath, 'usuariosDB.db');
    return await databaseFactory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async{
          await db.execute(
            '''
              CREATE TABLE usuarios(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                correo TEXT NOT NULL,
                usuario TEXT NOT NULL,
                password TEXT NOT NULL
              )
            '''
          );
        }
      ),
    );
  }
  Future<int> insertarUsuarios(
    String usuario,
    String correo,
    String password,
  )async{
    final db = await database;
    return await db.insert('usuarios',{
      'usuario' : usuario,
      'correo' : correo,
      'password' : password,
    });
  }

  Future<int> eliminarUsuario(
    int id,
  )async{
    final db = await database;
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> modificarUsuarios(
    int id,
    String usuario,
    String correo,
    String password,
  )async{
    final db = await database;
    return await db.update('usuarios',
    {
      'usuario' : usuario,
      'correo' : correo,
      'password' : password,
    },where: 'id = ?', whereArgs: [id],
    );
  }

  Future<List> obtenerUsuarios() async{
    final db = await database;
    return await db.query('usuarios');
  }
}