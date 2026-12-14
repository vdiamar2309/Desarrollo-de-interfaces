/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras.
[X] TODO: El botón aparece cuando el usuario lee el contenido completo del texto.
[X] TODO: Funcionalidad del slider.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:cat_game/data/data_avatar.dart';
import 'package:cat_game/select_avatar.dart';
import 'package:flutter_lorem/flutter_lorem.dart';
import 'package:material_ui/material_ui.dart';

class terms_conditions extends StatefulWidget {
  const terms_conditions({super.key});

  @override
  State<terms_conditions> createState() => _terms_conditionsState();
}

class _terms_conditionsState extends State<terms_conditions> {
  //Creo un controlador para el scroll
  final ScrollController _controller = ScrollController();
  //Indico los párrafos y las palabras del texto lo pongo aquí porque si no luego me cambia el texto al modificar el slider
  String _texto = lorem(paragraphs: 10, words: 1000);
  //Un booleano que si llega al final se muestra el botón
  bool _reachedEnd = false;

  @override
  void initState() {
    super.initState();
    //Creo un listener para el scroll en el caso en el que cumpla las condiciones de la posición que le he impuesto el boolean cambia
    //Aquí me he tenido que ayudar con IA la cual me puso algo de WidgetsBinding que no hice caso al final solo hice el controlador con ayuda
    _controller.addListener(_onScroll);
  }

  double _numeroJugadores = 1;
  final double maxJugadores = DataAvatar.rawData.length.toDouble();

  void _onScroll() {
    //La posición la pongo en una variable
    final pos = _controller.position;
    /*Si la posición de los pixeles es igual al maximo significa que se los "ha leido"
    He dejado un margen entre el maximo - 50 entonces en el caso que esté a 50 pixeles del final

    En resumen si está a 50 pixeles del final la posición cumple la condición y cambia el estado
    */
    if (pos.pixels >= pos.maxScrollExtent - 50) {
      setState(() => _reachedEnd = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    //Un scaffold que tiene un appbar
    return Scaffold(
      appBar: AppBar(
        //Color rosa
        backgroundColor: Color.fromRGBO(176, 32, 77, 1),
        //El título centrado
        title: Center(
          //El texto del título
          child: Text(
            "Términos y Condiciones",
            //Que el texto sea blanco
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          //El icono si está en los ultimos 50 pixeles antes del final
          if (_reachedEnd)
            IconButton(
              icon: Icon(Icons.radar, color: Colors.pink),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) => select_avatar(
                      numeroJugadores: _numeroJugadores.round(),
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: SingleChildScrollView(
        //El controlador del Scroll
        controller: _controller,
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          //el texto y el slider
          child: Column(
            children: [
              Text(_texto),
              Row(
                children: [
                  Icon(Icons.people, color: Color.fromRGBO(30, 30, 30, 1)),
                  //Expando la barra para que ocupe hasta el final de ancho
                  Expanded(
                    child: Slider(
                      max: maxJugadores,
                      divisions: maxJugadores.toInt(),
                      min: 1,
                      //Pongo un round para que no sea el label 1.0 y sea un numero redondo
                      //Round devuelve un int
                      label: "${_numeroJugadores.round()}",
                      onChanged: (double value) {
                        setState(() {
                          _numeroJugadores = value;
                        });
                      },
                      activeColor: Color.fromRGBO(14, 83, 98, 1),
                      inactiveColor: Color.fromRGBO(176, 32, 77, 1),
                      value: _numeroJugadores,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
