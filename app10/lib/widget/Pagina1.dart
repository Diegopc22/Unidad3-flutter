import 'package:app10/paginas/Inicio.dart';
import 'package:app10/paginas/pagina2.dart';
import 'package:app10/paginas/pagina3.dart';
import 'package:flutter/material.dart';

class Pagina1 extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Clase();
  }
}

class Clase extends State{
  int _index = 0;
  List<Widget> _paginas=[
      Inicio(),
      Pagina2(),
      Pagina3(),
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
        title: Text('Navigator Drawe'),
        backgroundColor: Color.fromARGB(255, 66, 133, 244),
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
                title: Text('Valida tu correo'),
                onTap: (){
                  _HacerClick(0);
                  Navigator.pop(context);
                },
              ),
              ListTile(leading: 
                Icon(
                Icons.attach_money,
                ),
                title: Text('Valida un precio'),
                onTap: (){
                  _HacerClick(1);
                  Navigator.pop(context);
                },
              ),
              ListTile(leading:
                Icon(
                Icons.phone
                ),
                title: Text('Valida un telefono'),
                onTap: (){
                  _HacerClick(2);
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