/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras.
[] TODO: El botón aparece cuando el usuario lee el contenido completo del texto.
[X] TODO: Funcionalidad del slider.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:cat_game/ui/slider_jugadores.dart';
import 'package:flutter_lorem/flutter_lorem.dart';
import 'package:material_ui/material_ui.dart';

class terms_conditions extends StatelessWidget {
  const terms_conditions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(176, 32, 77, 1),
        title: Center(
          child: Text(
            "Términos y Condiciones",
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          ?boton_terminos()
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(children: [
            Text(lorem(paragraphs: 10, words: 1000)),
            slider_jugadores()
          ]),
        ),
      ),
    );
  }
  Widget? boton_terminos() {


    bool params=false;
      if(params == true){
        return  IconButton(
          onPressed: null,
          icon:Icon(Icons.gamepad, color: Color.fromRGBO(239, 56, 103, 1))
        );
      } else {
        null;
      }
    }
}