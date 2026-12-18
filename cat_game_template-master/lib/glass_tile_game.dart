/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear el layout correspondiente para mostrar todos los elementos que se observan sin funcionalidad.
[] TODO: Añadir funcionalidad para que un cristal por fila sea fragil o resistente.
[] TODO: Actualizar el foco y resaltar la siguiente fila a saltar.
[] TODO: Calcular el número de intentos. 
[] TODO: Actualizar el número de intentos según vayamos errando. 
[] TODO: Mostrar mensaje cuando perdemos. 
[] TODO: Navegar a la pantalla winner.dart si ganamos. 
[] TODO: Mi código es legible y está bien comentando.
 */
import 'dart:math';

import 'package:material_ui/material_ui.dart';

class glass_tile_game extends StatefulWidget {
  final int _numerosJugadores;
  const new({super.key, required this._numerosJugadores});

  @override
  State<glass_tile_game> createState() => _glass_tile_gameState();
}

class _glass_tile_gameState extends State<glass_tile_game> {
  List<List<bool>> _cristales = [];
  List<bool> _rotos = [];
  late int _intentos;
  @override
  void initState() {
    setState(() {
      for (var i = 0; i < 8; i++) {
        bool b = Random().nextBool();
        List<bool> booleanos = [b, !b];
        _cristales.add(booleanos);
        //aprovecho para inicializar este
        _rotos.add(false);
        _intentos=widget._numerosJugadores;
      }
    });
  }
  //
  int _cristalActual = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //Color rosa
        backgroundColor: Color.fromRGBO(176, 32, 77, 1),
        //El título centrado
        title: Center(
          //El texto del título
          child: Text(
            "Glass Tile Games",
            //Que el texto sea blanco
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            for (int i = 0; i < _cristales.length; i++)
              Row(
                mainAxisAlignment: .center,
                children: [
                  for (final booleano in _cristales[i])
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: GestureDetector(
                        onTap: () {
                          if(_cristalActual==i){
                          if (booleano) {
                            setState(() {
                               _cristalActual++;
                            });
                          } else {
                            _intentos--;
                            }
                          }
                        },
                        child: Container(
                          width: 150,
                          height: 75,
                          color: booleano ? Colors.grey[500] : Colors.grey[200],
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
