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
                    child: FilasTabla(),
                  ),
                  Expanded(child: Container(color: Colors.black)),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [Expanded(child: Container(color: Colors.pink))],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilasTabla extends StatelessWidget {
  const FilasTabla({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            children: [
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
            ],
          ),
        ), Expanded(
          child: Row(
            children: [
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
            ],
          ),
        ), Expanded(
          child: Row(
            children: [
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
              Expanded(child: casilla()),
            ],
          ),
        ),
      ],
    );
  }

  Widget casilla() {
    return Container(
        decoration: BoxDecoration(
          color: const Color.fromRGBO(84, 110, 122, 1),
          border: Border.all(
            width: 0.1,
          ),
    ),
      child: const Center(child: Icon(Icons.shield,color: Color.fromRGBO(170, 183, 189,1),)));
  }
}
