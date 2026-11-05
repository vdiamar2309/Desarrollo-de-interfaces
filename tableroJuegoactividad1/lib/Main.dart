import 'package:flutter/material.dart';

void main() {
  runApp(AppCarmeloUno());
}

class AppCarmeloUno extends StatelessWidget {
  const AppCarmeloUno({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromRGBO(38, 50, 56, 1),
          title: Text("Tablero Juego Táctico"),
        ),
        //Creo una columa con 2 filas
        body: Column(
      children: [
      Expanded(
      flex: 2,
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Container(color: Colors.blue),
            ),
            Expanded(
              child: Container(color: Colors.red),
            ),
          ],
        ),
      ),
      Expanded(
        child: Row(
          children: [
            Expanded(
              child: Container(color: Colors.pink),
            ),
          ],
        ),
      ),
      ],
    ),
      )
    );
  }
}
