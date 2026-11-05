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
                  Expanded(flex: 2, child: FilasTabla()),
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            color: Color.fromRGBO(69, 90, 100, 1),
                            child: jugador(Colors.blue, 1, "Azul"),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            color: Color.fromRGBO(69, 90, 100, 1),
                            child: jugador(Colors.red, 2, "Rojo"),
                          ),
                        ),
                      ],
                    ),
                  ),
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

  Widget jugador(MaterialColor c, int numeroJugador, String color) {
    return Row(
      
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text.rich(
                softWrap: true,
                TextSpan(
                  text: "Jugador $numeroJugador ($color)",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                ),
              ),
              Icon(Icons.person, color: c, size: 30),
              Text.rich(
                softWrap: true,
                TextSpan(
                  text: "puntos: 120",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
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
        ),
      ],
    );
  }

  Widget casilla() {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(84, 110, 122, 1),
        border: Border.all(width: 0.1),
      ),
      child: const Center(
        child: Icon(Icons.shield, color: Color.fromRGBO(170, 183, 189, 1)),
      ),
    );
  }
}
