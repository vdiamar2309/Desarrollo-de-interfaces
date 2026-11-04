import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Pantalla());
}

class Pantalla extends StatelessWidget {
  const Pantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Contador());
  }
}

class Contador extends StatefulWidget {
  const Contador({super.key});

  @override
  State<Contador> createState() => _ContadorState();
}

class _ContadorState extends State<Contador> {
  int _numero = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Es cierto que no lo puse bien ni el numero ni eso
      bottomNavigationBar: BottomAppBar(
        child: Row(
          children: [
            Column(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _numero--;
                    });
                  },
                  icon: Icon(Icons.minimize),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _numero=0;
                    });
                  },
                  icon: Icon(Icons.exposure_zero),
                ),
              ],
            ),
            Column(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _numero++;
                    });
                  },
                  icon: Icon(Icons.plus_one),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Text.rich(TextSpan(text: _numero.toString(),),),
    );
  }
}
