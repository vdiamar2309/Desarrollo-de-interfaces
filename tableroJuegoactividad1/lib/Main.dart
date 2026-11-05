import 'package:flutter/material.dart';

void main() {
  runApp(AppCarmeloUno());
}

class AppCarmeloUno extends StatelessWidget {
  const AppCarmeloUno({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromRGBO(38, 50, 56, 1),
          title: Text("Tablero Juego Táctico"),
        ),
        body: Column(
          children: [
            Row(
              children: [
                Column(children: [SizedBox(width: 40,height: 30,child: Container(color: Colors.blue,),)]),
                Column(children: [SizedBox(width: 40,height: 30,child: Container(color: Colors.red,),)]),
              ],
            ),
            Row(children: [SizedBox(width: 200,height: 30,child: Container(color: Colors.pink,),)]),
          ],
        ),
      ),
    );
  }
}
