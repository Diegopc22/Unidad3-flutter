import 'package:app12/basededatos/databasehelper.dart';
import 'package:flutter/material.dart';

class Registrar extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Parte();
  }
}

class Parte extends State<Registrar>{
  final Color colorPrincipal = const Color.fromARGB(255, 203, 171, 88);
  final Color colorFondo = const Color.fromARGB(255, 19, 35, 71);
  final TextEditingController _usuario = new TextEditingController();
  final TextEditingController _correo = new TextEditingController();
  final TextEditingController _password = new TextEditingController();
  final TextEditingController _nombrecomleto = new TextEditingController();
  final TextEditingController _telefono = new TextEditingController();
  final _keyForm = GlobalKey<FormState>();
  bool _ocultar = true;
  Future <void> _guardarRegistro()async{
    final usuario = _usuario.text;
    final correo = _correo.text;
    final password = _password.text;
    final nombrecomleto = _nombrecomleto.text;
    final telefono = _telefono.text;
      await Databasehelper().insertarUsuarios(usuario,correo,password,nombrecomleto,telefono);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Usuario Registrado',
            style: TextStyle(color: colorFondo),
          ),
          backgroundColor: colorPrincipal,
          behavior: SnackBarBehavior.floating,
          ),
      );
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Form(
          key: _keyForm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 15,
              ),
              Card(
                elevation: 8,
                color: colorPrincipal,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Icon(Icons.person_add_alt_1_outlined, 
                        size: 25,
                        color: colorFondo,
                        ),
                        SizedBox(width: 25),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text("Crear Registro en la BD",
                                style: TextStyle(
                                  color: colorFondo,
                                ),
                              ),
                              Text("Ingresa los datos correctos",
                                style: TextStyle(
                                    color: colorFondo,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                ),
              ),
              SizedBox(height: 25),
              TextFormField(
                controller: _correo,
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
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "Mail",
                  hintText: 'Ingresa un Correo',
                  prefixIcon: Icon(Icons.email),
                  filled: true,
                  fillColor: colorPrincipal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 25),
              TextFormField(
                controller: _usuario,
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
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Usuario",
                  hintText: 'Ingresa un Usuario',
                  prefixIcon: Icon(Icons.person_add),
                  filled: true,
                  fillColor: colorPrincipal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 25),
              TextFormField(
                controller: _nombrecomleto,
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
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Nombre completo",
                  hintText: 'Ingresa un Nombre completo',
                  prefixIcon: Icon(Icons.person),
                  filled: true,
                  fillColor: colorPrincipal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 25),
              TextFormField(
                controller: _telefono,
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
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Telefono",
                  hintText: 'Ingresa un Telefono',
                  prefixIcon: Icon(Icons.phone),
                  filled: true,
                  fillColor: colorPrincipal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 25),
              TextFormField(
                controller: _password,
                validator: (valor){
                  if(valor == null || valor.isEmpty){
                    return 'Ingresa una contrseña';
                  }
                  final expresion = RegExp(r'^[a-zA-Z0-9ñÑ]+$');
                  if(!expresion.hasMatch(valor)){
                    return 'Ingresa una contrseña valida';
                  }
                  return null;
                },
                obscureText: _ocultar,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: "Password",
                  hintText: 'Ingresa una contrseña',
                  prefixIcon: Icon(Icons.lock_clock_outlined),
                  filled: true,
                  suffixIcon: IconButton(
                    onPressed: (){setState(() {
                      _ocultar = !_ocultar;
                    });
                    },
                    icon: Icon(
                      _ocultar ? Icons.visibility_off : Icons.visibility,
                    ),
                    ),
                  fillColor: colorPrincipal,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 25),
              ElevatedButton(
                onPressed: (){
                    if(_keyForm.currentState?.validate() ?? false){
                      _guardarRegistro();
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Ingresa los datos correctos'),
                        ),
                      );
                    }
                  },
                style: ElevatedButton.styleFrom(
                      backgroundColor: colorPrincipal,
                      elevation: 3,
                      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                child: const Text('Confirmar',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 19, 35, 71),
                  ),
                ),
              ),
            ],
          ),
          ),
      ),
    );
  }
}