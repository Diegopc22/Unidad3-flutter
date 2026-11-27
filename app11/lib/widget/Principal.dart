import 'package:app11/vistas/agregar.dart';
import 'package:app11/vistas/mostrardatos.dart';
import 'package:flutter/material.dart';

class Principal extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Clase();
  }
}

class Clase extends State{
  int _index = 0;
  final List<String> _titulos = [
    'Mostrar Datos',
    'Agregar',

  ];
  List<Widget> _paginas=[
      Mostrar(),
      Agregar(),
  ];

  void _HacerClick(int index){
    setState(() {
      _index = index;
    });
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[_index],
        style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 66, 133, 244),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: const Color.fromARGB(255, 251, 188, 5),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.all(5),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 255, 255),
              ),
              child: Column(
                children: [
                  const SizedBox(width: 4),
                  Image.asset(
                    'assets/img2.png',
                    width: 130,
                    height: 65,
                    fit: BoxFit.contain,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text('Buscador'),
                      Text('Validaciones'),
                    ],
                  ),
                  SizedBox(height: 3),
                  Text('Google'),
                ],
              ),
              ),
              ListTile(leading: 
              Icon(
                Icons.mail
                ),
                title: Text('Mostrar'),
                onTap: (){
                  _HacerClick(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(leading: 
                Icon(
                  Icons.add,
                ),
                title: Text('Agregar'),
                onTap: (){
                  _HacerClick(1);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.close, color: Colors.red,),
                title: Text('Cerrer', style: TextStyle(color: Colors.red)),
                onTap: (){
                  Navigator.pop(context);
                },
              ),
          ],
        ),
      ),
      body: _paginas[_index],
    );
  }
}