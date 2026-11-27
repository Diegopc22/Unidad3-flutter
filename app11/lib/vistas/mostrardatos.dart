
import 'package:app11/basedatos/databasehelper.dart';
import 'package:flutter/material.dart';

class Mostrar extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Clase();
  }
}

class Clase extends State{
  final _keyForm = GlobalKey<FormState>();
  
  void initState(){
    super.initState();
    _cargarDatos();
  }

  var _usuarios = [];
  bool _cargando = true;

  Future <void> _cargarDatos() async{
    final datos = await Databasehelper().obtenerUsuarios();
    setState(() {
      _usuarios = datos;
      _cargando = false;
    });
  }
  Future<void> _modificarUsuario(int id, String usuario, String correo, String password) async{
    TextEditingController nuevousuario = TextEditingController();
    TextEditingController nuevocorreo = TextEditingController();
    TextEditingController nuevopassword = TextEditingController();
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text('Confirmar a Modificar \n ¿Deseas Modificar a $usuario?'),
        content: SingleChildScrollView(
          child: Form(
          key: _keyForm,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nuevousuario,
                  validator: (valor){
                  if(valor == null || valor.isEmpty){
                    return 'Ingresa un usuario';
                  }
                  final expresion = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ]+$');
                  if(!expresion.hasMatch(valor)){
                    return 'Ingresa un usuario valido';
                  }
                  return null;
                },
                  decoration: InputDecoration(
                    labelText: '$usuario',
                  ),
                ),
                TextFormField(
                  controller: nuevocorreo,
                  validator: (valor){
                  if(valor == null || valor.isEmpty){
                    return 'Ingresa un correo';
                  }
                  final expresion = RegExp(r'^[\w.-]+@([\w-]+\.)+[\w-]{2,}$');
                  if(!expresion.hasMatch(valor)){
                    return 'Ingresa un correo valido';
                  }
                  return null;
                },
                  decoration: InputDecoration(
                    labelText: '$correo',
                  ),
                ),
                TextFormField(
                  controller: nuevopassword,
                  validator: (valor){
                  if(valor == null || valor.isEmpty){
                    return 'Ingresa un contraseña';
                  }
                  final expresion = RegExp(r'^[a-zA-Z0-9ñÑ]+$');
                  if(!expresion.hasMatch(valor)){
                    return 'Ingresa una contraseña valida';
                  }
                  return null;
                },
                  decoration: InputDecoration(
                    labelText: '$password',
                  ),
                ),
              ],
            ),
          ),
        ),
        ),
        actions: [
          TextButton(
            onPressed: ()async{
              if(nuevocorreo.text.isEmpty ||
              nuevousuario.text.isEmpty ||
              nuevopassword.text.isEmpty){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Alguana de las cajas de texto estan vacias')),
                );
                return;
              }else{
                if(_keyForm.currentState?.validate() ?? false){
                  await Databasehelper().modificarUsuarios(
                    id,
                    nuevousuario.text,
                    nuevocorreo.text,
                    nuevopassword.text,
                  );
                  _cargarDatos();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Usuario Editado",
                      style: TextStyle(color: Colors.white)),
                      backgroundColor: Colors.blueAccent,
                      behavior: SnackBarBehavior.floating,
                      ),
                    );
                  Navigator.pop(context);
                }else{
                  return;
                }
              }
            }, 
            child: Text("Modificar")
            ),
            TextButton(
              onPressed: () => Navigator.pop(context), 
              child: Text("Cerrar")),
        ],
      ));
  }
  Future<void> _eliminarUsuario(int id, String usuario) async{
    final confirmacion = await showDialog<bool>(
      context: context, 
      builder: (context) => AlertDialog(
        title: Text('Confirmar eliminación'),
        content: Text('¿Deseas eliminar al $usuario?'),
        actions: [
          TextButton(
            onPressed:()=> Navigator.pop(context,true), 
            child: Text('Elimniar',
              style: TextStyle(color: Colors.red),
            ),
          ),
          TextButton(
            onPressed:()=> Navigator.pop(context,false), 
            child: Text('Cancelar',
              style: TextStyle(color: Colors.black),
            ),
          ),
        ],
      ));
      if(confirmacion == true){
        await Databasehelper().eliminarUsuario(id);
        _cargarDatos();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Usuario Eliminado"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            ),
          );
      }
  }
  //int numero = 3;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: ListView.separated(
      itemCount: _usuarios.length,
      separatorBuilder: (context, index) => SizedBox(
        height: 10,
      ),
      itemBuilder: (context, index){
      final usuario = _usuarios[index];
        return Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(5),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 5,
            ),
            leading: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(3),
              ),
              child:  Icon(
                Icons.person,
                color: Colors.white,
                size: 25,
              ),
            ),
            title: Text(
              usuario['usuario'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.blueAccent,
              ),
            ),
            subtitle: Text(
              usuario['correo'],
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.blueAccent,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit_outlined),
                  color: Colors.green,
                  onPressed: ()=>_modificarUsuario(
                    usuario['id'] as int,
                    usuario['usuario'] as String,
                    usuario['correo'] as String,
                    usuario['password'] as String
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline),
                  color: Colors.red,
                  onPressed: ()=>_eliminarUsuario(
                    usuario['id'] as int,
                    usuario['usuario'] as String,
                  ),
                ),
              ],
            ),
          ),
        );
      },
      ),
    );
  }
}