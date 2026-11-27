import 'package:app9/partes/centro.dart';
import 'package:app9/partes/derecha.dart';
import 'package:app9/partes/izquierda.dart';
import 'package:flutter/material.dart';

class Inicio extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Clase();
  }
}
class Clase extends State<Inicio>{
  int _index = 0;
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Practica 1'),
        backgroundColor: const Color.fromARGB(255, 211, 246, 246),
      ),
      body: _index == 0 ? Izquierda(): (_index == 1 ? Centro() : Derecha()),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_rounded),
            label: "Izquierdo"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle),
            label: "Centro"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.zoom_out),
            label: "Derecho"
          ),
        ],
        currentIndex: _index,
        selectedItemColor: Colors.deepPurpleAccent,
        onTap: (index){
          setState(() {
            _index = index;
          });
        }
        ),
    );
  }
}