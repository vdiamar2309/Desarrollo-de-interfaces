/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[-] TODO: Crear y añadir elementos y estilos de un personaje.
[-] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles.
[-] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje.
[-] TODO: Actualizar contador situado en la parte superior derecha.
[-] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos.
[-] TODO: Mostrar el boton para pasar a la siguiente pantalla.
[-] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll.
[-] TODO: Mi código es legible y está bien comentando.
 */
import 'package:cat_game/data/avatar.dart';
import 'package:material_ui/material_ui.dart';

class opponents extends StatefulWidget {
  final int _idjugador;
  final List<Avatar> _avatares;
  const opponents({
    super.key,
    required this._avatares,
    required this._idjugador,
  });

  @override
  State<opponents> createState() => _opponentsState();
}

class _opponentsState extends State<opponents> {
  @override
  void initState() {
    for (Avatar a in widget._avatares) {
      if (a.id != widget._idjugador) {
        setState(() {
          _listaavatares.add(a);
        });
      }
    }
  }

  List<Avatar> _seleccionados = [];
  final List<Avatar> _listaavatares = [];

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
            "Choose yours opponents",
            //Que el texto sea blanco
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [Text("${_seleccionados.length}/${_listaavatares.length}")],
      ),
      body: Row(
        children: [
          Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              SizedBox(
                height: 300,
                child: ListView.builder(
                  padding: EdgeInsets.all(10),
                  scrollDirection: .horizontal,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      child: Padding(
                        padding: const EdgeInsetsGeometry.only(right: 10),
                        child: Container(
                          width: 300,
                          color: index % 2 == 0
                              ? Color.fromRGBO(176, 32, 77, 1)
                              : Color.fromRGBO(14, 83, 98, 1),
                        ),
                      ),
                    );
                  },
                  itemCount: _listaavatares.length,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
