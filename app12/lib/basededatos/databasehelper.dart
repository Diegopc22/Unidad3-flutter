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
    final path = join(dbpath, 'agenda.db');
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
          await db.execute(
            '''
              CREATE TABLE datos(
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                nombre TEXT NOT NULL,
                telefono TEXT NOT NULL,
                id_usuario INTEGER NOT NULL UNIQUE,
                FOREIGN KEY (id_usuario) REFERENCES usuarios (id) ON DELETE CASCADE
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
    String nombre,
    String telefono,
  )async{
    final db = await database;
    return await db.transaction((txn) async{
      final idUsuarios = await txn.insert(
        'usuarios',
        {
          'usuario' : usuario,
          'correo' : correo,
          'password' : password,
        });
        await txn.insert(
          'datos',
          {
            'nombre' : nombre,
            'telefono' : telefono,
            'id_usuario' : idUsuarios
          });
          return idUsuarios;
    });
  }

  Future<int> eliminarUsuario(
    int id,
  )async{
    final db = await database;
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> modificarUsuarios(
    int id,
    String usuario,
    String correo,
    String password,
    String nombre,
    String telefono
  )async{
    final db = await database;
    await db.transaction((txn)async{
      await txn.update(
        'usuarios', 
        {
          'correo' : correo,
          'usuario' : usuario,
          'password' : password
        },
        where: 'id = ?',
        whereArgs: [id],
        );
        final idAmodificar = await txn.update(
          'datos', 
          {
            'nombre' : nombre,
            'telefono' : telefono,
          },
          where: 'id = ?',
          whereArgs: [id],
        );
        if (idAmodificar == 0){
          print('El usuario no tiene nombre');
        }
    });
  }

  Future<List<Map<String, Object?>>> obtenerUsuarios() async {
  final db = await database;
  return await db.rawQuery('''
      SELECT 
        u.id, 
        u.correo, 
        u.usuario, 
        u.password, 
        d.id AS id_datos,
        d.nombre,
        d.telefono,
        d.id_usuario
      FROM usuarios u
      INNER JOIN datos d ON u.id = d.id_usuario
      ORDER BY u.id DESC
  ''');
}
}