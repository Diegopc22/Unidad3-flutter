import 'package:flutter/material.dart';

class Centro extends StatefulWidget{
  @override
  State<StatefulWidget> createState(){
    return Parte();
  }
}

class Parte extends State<Centro>{
  TextEditingController cc = TextEditingController();
  void _Validar(){
    final correo = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
    String ca = cc.text;
    if(correo.hasMatch(ca)){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Si es un correo valido")),
        );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("No es un correo valido")),
        );
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Centro'),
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
                    controller: cc,
                    decoration: InputDecoration(
                      labelText: 'Ingresa un correo',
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