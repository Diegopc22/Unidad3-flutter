
import 'package:flutter/material.dart';

class Pagina3 extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Pagina3>{
  TextEditingController ct = TextEditingController();
  void _Validar(){
    final telefono = RegExp(r'^\+?[1-9]\d{0,2}\s?\d{10}$');
    String ca = ct.text;
    if(telefono.hasMatch(ca)){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Si es un numero de telefono valido")),
        );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("No es un numero de telefono valido")),
        );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: const Color.fromARGB(255, 255, 255, 255),
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: ct,
                    decoration: InputDecoration(
                      labelText: 'Ingresa un numero de telefono',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 50),
                  ElevatedButton(
                    onPressed: _Validar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color.fromARGB(255, 251, 188, 5),
                      elevation: 3,
                      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text('Validar',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}