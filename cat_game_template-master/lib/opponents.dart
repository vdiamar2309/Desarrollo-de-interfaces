/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear y añadir elementos y estilos de un personaje.
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles.
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje.
[X] TODO: Actualizar contador situado en la parte superior derecha.
[X] TODO: Mostrar el mensaje cuando se intenta seleccionar más de los personajes admitidos.
[X] TODO: Mostrar el boton para pasar a la siguiente pantalla.
[No se centra] TODO: Se mantienen los estilos de los elementos seleccionados cuando hacemos scroll.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:cat_game/data/avatar.dart';
import 'package:cat_game/glass_tile_game.dart';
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
      } else {
        _imagenPersonaje = a.image!;
      }
    }
  }

  List<Avatar> _seleccionados = [];
  final List<Avatar> _listaavatares = [];
  static const int _max = 6;
  late String _imagenPersonaje;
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
        actions: [Text("${_seleccionados.length}/$_max")],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(
                height: 300,
                child: ListView.builder(
                  padding: EdgeInsets.all(10),
                  scrollDirection: .horizontal,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          //Si hay un elemento que ya tiene ese id devuelvo null en el caso contrario se añade
                          //Esto es para preveer que cuando ya esté selecionado y hacer de nuevo click se siga añadiendo el elemento y no esté de forma repetida
                          _seleccionados.any(
                                (element) =>
                                    element.id == _listaavatares[index].id,
                              )
                              ? null
                              : _seleccionados.add(_listaavatares[index]);
                        });
                      },
                      onDoubleTap: () {
                        setState(() {
                          _seleccionados.remove(_listaavatares[index]);
                        });
                      },
                      child: Padding(
                        padding: const EdgeInsetsGeometry.only(right: 10),
                        child: Container(
                          width: 300,
                          color:
                              _seleccionados.any(
                                (element) =>
                                    element.id == _listaavatares[index].id,
                              )
                              ? Color.fromRGBO(176, 32, 77, 1)
                              : Color.fromRGBO(14, 83, 98, 1),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(
                                  child: Text(
                                    "I'm ${_listaavatares[index].firstName} ",
                                    style: TextStyle(
                                      fontWeight: .bold,
                                      color: Colors.grey[300],
                                      fontSize: 30,
                                    ),
                                  ),
                                ),
                              ),
                              Center(
                                child: Text(
                                  "${_listaavatares[index].lastName}",
                                  style: TextStyle(
                                    fontWeight: .bold,
                                    color: Colors.teal[500],
                                    fontSize: 40,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      width: 160,
                                      height: 160,
                                      child: Image.asset(
                                        _listaavatares[index].image!,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: .start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 5,
                                        ),
                                        child: Text(
                                          "${_listaavatares[index].jobTitle}",
                                          style: TextStyle(
                                            fontWeight: .bold,
                                            color: Colors.grey[300],
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 5,
                                        ),
                                        child: Text(
                                          "${_listaavatares[index].age}",
                                          style: TextStyle(
                                            fontWeight: .bold,
                                            color: Colors.grey[300],
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  itemCount: _listaavatares.length,
                ),
              ),
              if (_seleccionados.length >= 6)
                Center(
                  child: TextButton(
                    onPressed: () {
                      if (_seleccionados.length > 6) {
                        showDialog(
                          //El builder
                          builder: (BuildContext context) =>
                              //El alert dialog el titulo que me he inventado
                              AlertDialog(
                                title: const Text("Debe haber como maximo 6"),
                                //EL contenido que más de lo mismo
                                content: const Text(
                                  "Seleccione quita personajes HASTA LLEGAR A LOS 6",
                                ),
                                //ahora pondré un botón que haga un pop y se quite la pantalla
                                actions: [
                                  //En las acciones digo que al ser presionado volver haga un pop de la pantalla emergente
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, "Volver");
                                    },
                                    child: Text("Volver"),
                                  ),
                                ],
                              ),
                          //Y estoy obligado a pasarle el contexto por lo cual lo pongo
                          context: context,
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) => glass_tile_game(
                              numerosJugadores: _seleccionados.length,
                              imagenPersonaje: _imagenPersonaje,
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(
                      "HERE WE GOOOOOOOOOOOOOO!!!!!!!!!!!!!!!!!!!!!!!!",
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
