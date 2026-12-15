/*
[X] TODO: Añadir elementos y estilos de la cabecera.
[X] TODO: Crear y añadir elementos y estilos de un personaje.
[X] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles.
[X] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje.
[????] TODO: Mostrar el mensaje cuando se selecciona un personaje.
[X] TODO: Funcionalidad del botón de la parte superior derecha.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:cat_game/data/avatar.dart';
import 'package:cat_game/data/data_avatar.dart';
import 'package:material_ui/material_ui.dart';

class select_avatar extends StatefulWidget {
  //Necesito double por lo cual lo pondré double aquí
  final int _numeroJugadores;
  const select_avatar({super.key, required int this._numeroJugadores});

  @override
  State<select_avatar> createState() => _select_avatarState();
}

class _select_avatarState extends State<select_avatar> {
  @override
  void initState() {
    //Necesito el numero de jugadores para inicializar la lista de avatares
    _avatares = DataAvatar().toList(
      cantidadPersonajes: widget._numeroJugadores,
    );
  }

  //Al no ser inicializado debe ser late
  late final List<Avatar> _avatares;
  int _idSeleccionado = -1;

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
            "Choose your avatar",
            //Que el texto sea blanco
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          IconButton(
            iconSize: 35,
            onPressed: null,
            icon: Icon(Icons.sports_mma, color: Colors.white),
          ),
        ],
      ),
      //El scroll de la pantalla
      body: SingleChildScrollView(
        //Y un wrap para que los elementos que se coloquen de forma vertical

        child: SizedBox(
          width: .infinity,
          child: Wrap(
            //Lo alineo al centro
            alignment: .center,
            spacing: 10,
            direction: .horizontal,
            children: [
              //Aquí se me ocurrió hacer un for en children porque se lo vi a Santos
              //Para que tenga todos los avatares un circulo
              for (Avatar a in _avatares)
                //Aquí al no ser requerido la imagen me obliga porque puede ser nulable pero he hecho que tenga una imagen por narices en el toList
                SizedBox(
                  width: 135,
                  height: 135,
                  //creo un detector de gestos
                  child: GestureDetector(
                    //Si cambiaba el color con una variable todos se iban a cambiar entonces pensé que el color podría cambiar dependiendo el id del que pulsaba
                    onDoubleTap: () {
                      setState(() {
                        if(_idSeleccionado==a.id){
                          _idSeleccionado=-1;
                        }
                      });
                    },
                      //Problema en cualquier circulo va a hacer que se deseleccione
                    onLongPress: () {
                      setState(() {
                        _idSeleccionado = a.id!;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: CircleAvatar(
                        //Si el id es el mismo que el de la variable del valor actual del for entonces es del color predeterminado o el seleccionado
                        backgroundColor: _idSeleccionado == a.id
                            ? Color.fromRGBO(176, 32, 77, 1)
                            : Color.fromRGBO(14, 83, 98, 1),
                        child: SizedBox(
                          width: 75,
                          height: 75,
                          child: Image.asset(a.image!),
                        ),
                      ),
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
