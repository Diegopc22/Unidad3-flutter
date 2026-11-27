import 'package:app12/elementos/mostrar.dart';
import 'package:app12/elementos/registrar.dart';
import 'package:flutter/material.dart';

class Inicio extends StatefulWidget{
  @override
  State<Inicio> createState()=> Clase();
}

class Clase extends State<Inicio>{
  final Color colorPrincipal = const Color.fromARGB(255, 203, 171, 88);
  final Color colorFondo = const Color.fromARGB(255, 19, 35, 71);
  int _index = 0;
  final List<String> _titulos = ['Registro de Personas', 'Mostrar Personas'];
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        elevation: 8,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_titulos[_index],
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold
            ),
            ),
            Text("Sistema Movíl con BD",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold
            ),
            ),
          ],
        ),
        leading: Padding(
          padding: EdgeInsets.all(20),
          child: Icon(Icons.storage_rounded, size: 20,
          color: const Color.fromARGB(255, 19, 35, 71)),
        ),
        backgroundColor: colorPrincipal,
        foregroundColor: const Color.fromARGB(255, 19, 35, 71),
      ),
      body: _index == 0 ? Registrar(): Mostrar(),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.app_registration, color: colorPrincipal),
            label: "Registrar"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.remove_red_eye, color: colorPrincipal),
            label: "Mostrar"
          ),
        ],
        currentIndex: _index,
        selectedItemColor: const Color.fromARGB(255, 19, 35, 71),
        onTap: (index){
          setState(() {
            _index = index;
          });
        }
        ),
    );
  }
}