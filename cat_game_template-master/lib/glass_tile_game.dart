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

import 'package:cat_game/ui/panel_cristal.dart';
import 'package:material_ui/material_ui.dart';

class glass_tile_game extends StatefulWidget {
  final int _numerosJugadores;
  final String _imagenPersonaje;
  const glass_tile_game({
    super.key,
    required this._numerosJugadores,
    required this._imagenPersonaje,
  });

  @override
  State<glass_tile_game> createState() => _glass_tile_gameState();
}

class _glass_tile_gameState extends State<glass_tile_game> {
  List<List<PanelCristal>> cristales = [];
  List<PanelCristal> _rotos = [];
  late int intentos;
  @override
  void initState() {
    super.initState();
    cristales = inicializarListaPaneles();
    intentos = Random().nextInt(widget._numerosJugadores) + 1;
  }

  int _cristalActual = 0;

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
            for (int i = 0; i < cristales.length; i++)
              Row(
                mainAxisAlignment: .center,
                children: [
                  for (PanelCristal panel_cristal in cristales[i])
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: GestureDetector(
                        onTap: () {
                          if (_cristalActual == panel_cristal.index) {
                            if (!panel_cristal.seRompe) {
                              setState(() {
                                _cristalActual++;
                              });
                            } else {
                              setState(() {
                                _rotos.add(panel_cristal);
                                if (intentos != 0) {
                                  intentos--;
                                } else {
                                  intentos=0;
                                }
                                if (intentos == 0) {
                                  Navigator.pushNamed(context, '/loser');
                                }
                              });
                            }
                          }
                        },
                        child: Container(
                          width: 150,
                          height: 50,
                          color: _rotos.contains(panel_cristal)
                              ? Colors.grey[200]
                              : Colors.grey[500],
                        ),
                      ),
                    ),
                ],
              ),
            Row(
              mainAxisAlignment: .center,
              children: [
                Center(
                  child: SizedBox(
                    width: 32,
                    height: 32,
                    child: Image.asset(widget._imagenPersonaje),
                  ),
                ),
                Text(
                  intentos.toString(),
                  style: TextStyle(fontSize: 30, fontWeight: .bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
