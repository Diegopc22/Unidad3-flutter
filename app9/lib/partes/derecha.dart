import 'package:flutter/material.dart';

class Derecha extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Parte();
  }
}

class Parte extends State<Derecha>{
  TextEditingController cp = TextEditingController();
  void _Validar(){
    final precio = RegExp(r'^\$?\d+(\.\d{1,2})?$');
    String ca = cp.text;
    if(precio.hasMatch(ca)){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Si es un precio valido")),
        );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("No es un precio valido")),
        );
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Derecha'),
        backgroundColor: Colors.greenAccent,
      ),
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
                    controller: cp,
                    decoration: InputDecoration(
                      labelText: 'Ingresa un precio',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 50),
                  ElevatedButton(
                    onPressed: _Validar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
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