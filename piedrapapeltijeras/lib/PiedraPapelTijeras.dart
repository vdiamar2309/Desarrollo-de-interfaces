import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const Piedrapapeltijeras());
}

class Piedrapapeltijeras extends StatelessWidget {
  const Piedrapapeltijeras({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          toolbarHeight: 140,
          backgroundColor: const Color.fromRGBO(238, 238, 238, 1),
          title: const Text(
            'Piedra-Papel-Tijeras',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color.fromRGBO(153, 153, 153, 1),
            ),
          ),
        ),
        body: const WidgetBody(),
      ),
    );
  }
}

class WidgetBody extends StatefulWidget {
  const WidgetBody({super.key});

  @override
  State<WidgetBody> createState() => _WidgetBodyState();
}

class _WidgetBodyState extends State<WidgetBody> {
  final List<String> opciones = ['rock', 'paper', 'scissors'];

  String jugador1 = 'rock';
  String jugador2 = 'paper';
  String resultado = 'Jugador 2 gana';

  void jugar() {
    setState(() {
      jugador1 = opciones[Random().nextInt(opciones.length)];
      jugador2 = opciones[Random().nextInt(opciones.length)];

      if (jugador1 == jugador2) {
        resultado = 'Empate';
      } else if ((jugador1 == 'rock' && jugador2 == 'scissors') ||
          (jugador1 == 'paper' && jugador2 == 'rock') ||
          (jugador1 == 'scissors' && jugador2 == 'paper')) {
        resultado = 'Jugador 1 gana';
      } else {
        resultado = 'Jugador 2 gana';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(child: mostrarJugador('Player 1', jugador1)),
                Expanded(child: mostrarJugador('Player 2', jugador2)),
              ],
            ),
          ),
          Text(
            resultado,
            style: const TextStyle(fontSize: 32),
          ),
          const SizedBox(height: 60),
          SizedBox(
            width: double.infinity,
            height: 65,
            child: ElevatedButton(
              onPressed: jugar,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromRGBO(220, 77, 77, 1),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'PULSAR',
                style: TextStyle(fontSize: 22),
              ),
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget mostrarJugador(String nombre, String opcion) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(nombre, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 15),
        Image.asset(
          'assets/images/$opcion.png',
          width: 145,
          height: 145,
        ),
      ],
    );
  }
}