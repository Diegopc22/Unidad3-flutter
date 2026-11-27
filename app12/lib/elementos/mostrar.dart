import 'package:app12/basededatos/databasehelper.dart';
import 'package:flutter/material.dart';

class Mostrar extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Parte();
  }
}

class Parte extends State<Mostrar>{
  final Color colorPrincipal = const Color.fromARGB(255, 203, 171, 88);
  final Color colorFondo = const Color.fromARGB(255, 19, 35, 71);
  final _keyForm = GlobalKey<FormState>();
  
  void initState(){
    super.initState();
    _cargarDatos();
  }

  List <Map<String,Object?>> _usuarios = [];

  bool _cargando = true;

  Future <void> _cargarDatos() async{
    final datos = await Databasehelper().obtenerUsuarios();
    setState(() {
      _usuarios = List <Map<String,Object?>>.from(datos);
      _cargando = false;
    });
  }
  Future<void> _modificarUsuario(int id, String usuario, String correo, String password, String nombre, String telefono) async{
    TextEditingController nuevousuario = TextEditingController();
    TextEditingController nuevocorreo = TextEditingController();
    TextEditingController nuevopassword = TextEditingController();
    TextEditingController nuevonombre = TextEditingController();
    TextEditingController nuevotelefono = TextEditingController();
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
                    hintText: 'Escribre un usuario',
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
                    hintText: 'Escribre un correo',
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
                    hintText: 'Escribre una contraseña',
                  ),
                ),
                TextFormField(
                  controller: nuevonombre,
                  validator: (valor){
                  if(valor == null || valor.isEmpty){
                    return 'Ingresa un nombre';
                  }
                  final expresion = RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ ]+$');
                  if(!expresion.hasMatch(valor)){
                    return 'Ingresa un nombre valido';
                  }
                  return null;
                },
                  decoration: InputDecoration(
                    labelText: '$nombre',
                    hintText: 'Escribre un nombre',
                  ),
                ),
                TextFormField(
                  controller: nuevotelefono,
                  validator: (valor){
                  if(valor == null || valor.isEmpty){
                    return 'Ingresa un telefono';
                  }
                  final expresion = RegExp(r'^\d{10}$');
                  if(!expresion.hasMatch(valor)){
                    return 'Ingresa un telefono valido';
                  }
                  return null;
                },
                  decoration: InputDecoration(
                    labelText: '$telefono',
                    hintText: 'Escribre un telefono',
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
              nuevopassword.text.isEmpty ||
              nuevonombre.text.isEmpty ||
              nuevotelefono.text.isEmpty){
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
                    nuevonombre.text,
                    nuevotelefono.text,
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
  void _MostrarDalog(String usuario, String correo, String nombre, String telefono){
    showDialog(
    context: context, 
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Datos generales',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: colorPrincipal,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Usuario: $usuario',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: colorFondo,
              ),
            ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(),
            const SizedBox(height: 6),
            Text(
              'Correo',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            Text(
              correo,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: colorFondo,
              ),
              ),
              const SizedBox(height: 10),
              Text(
                'Nombre completo',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              Text(
                nombre,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: colorFondo,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Teléfono',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              Text(
                telefono,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: colorFondo,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cerrar',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: colorFondo,
              ),
            ),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: _usuarios.isEmpty 
      ? Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            color: colorPrincipal,
            width: double.infinity,
            height: 50,
            alignment: Alignment.center,
            child: Text("Base de datos vacia",
              style: TextStyle(
                color: colorFondo,  
                fontSize: 18,
                fontWeight: FontWeight.bold
            ),
      ),
          ),
        ],
        
      ):
      ListView.separated(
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
                color: colorPrincipal,
                borderRadius: BorderRadius.circular(3),
              ),
              child:  Icon(
                Icons.person,
                color: colorFondo,
                size: 25,
              ),
            ),
            title: Text(
              usuario['usuario'].toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: colorPrincipal,
              ),
            ),
            subtitle: Text(
              usuario['nombre'].toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: colorFondo,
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
                    usuario['password'] as String,
                    usuario['nombre'] as String,
                    usuario['telefono'] as String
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
            onTap: () {
              _MostrarDalog(
                usuario['usuario'].toString(),
                usuario['correo'].toString(), 
                usuario['nombre'].toString(),
                usuario['telefono'].toString(),
              );
            },
          ),
        );
      },
      ),
    );
  }
}