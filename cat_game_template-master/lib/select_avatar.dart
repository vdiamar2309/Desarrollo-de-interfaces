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
import 'package:cat_game/opponents.dart';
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
            //Código basado en lo que pone
            //https://api.flutter.dev/flutter/material/AlertDialog-class.html
            //En el caso que sea presionado
            onPressed: () {
              //He considerado que -1 es el valor que no tenga ningún seleccionado es -1
              if (_idSeleccionado == -1) {
                //Puedo hacer un null pero me da igual
                //null;
                //Muestra un dialogo que devuelve un future eso me da igual por lo cual sigo con lo mio
                showDialog(
                  //El builder
                  builder: (BuildContext context) =>
                      //El alert dialog el titulo que me he inventado
                      AlertDialog(
                        title: const Text(
                          "Debe haber un seleccionado para continuar",
                        ),
                        //EL contenido que más de lo mismo
                        content: const Text(
                          "Seleccione un personaje para el cambio de pantalla",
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
                // En el caso contrario significa que no es -1 entonces pasa a la siguiente
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) =>
                        //He considerado pasar el id para luego filtrar si no es el que yo mismo elegí
                        //En la siguiente hay que mostrar tódo menos el elegido
                        opponents(
                          avatares: _avatares,
                          idjugador: _idSeleccionado,
                        ),
                  ),
                );
              }
            },
            icon: Icon(Icons.sports_mma, color: Colors.white),
          ),
        ],
      ),
      //El scroll de la pantalla
      body: SingleChildScrollView(
        //Y un wrap para que los elementos que se coloquen de forma vertical

        child: SizedBox(
          //Tengo que ponerlo que sea infinito porque si no es muy estrecho y se ve de uno en uno pegado a la izquierda la pantalla los circulos
          //Y usar expanded me da error
          width: .infinity,
          //Wrap para que se ponga uno al lado de otro en el caso que no quepan más se pone abajo
          /* https://api.flutter.dev/flutter/widgets/Wrap-class.html
          * Esto también lo copié
          * Más detallado https://youtu.be/z5iw2SeFx2M
          */

          child: Wrap(
            //Lo alineo al centro
            alignment: .center,
            //Espacio en el centro
            spacing: 10,
            //Horizontal la direción en vez de vertical para que se ponga al lado y no abajo hasta que se llene que no se va a llenar porque está el ScrollView
            direction: .horizontal,
            children: [
              //Aquí se me ocurrió hacer un for en children porque se lo vi a Santos
              //Para que tenga todos los avatares un circulo
              for (Avatar a in _avatares)
                //Aquí al no ser requerido la imagen me obliga porque puede ser nulable pero he hecho que tenga una imagen por narices en el toList
                //El tamaño lo he puesto así para que sea más grande el circulo que la imagen y quepan 3
                SizedBox(
                  width: 135,
                  height: 135,
                  //creo un detector de gestos
                  child: GestureDetector(
                    //Si cambiaba el color con una variable todos se iban a cambiar entonces pensé que el color podría cambiar dependiendo el id del que pulsaba
                    onDoubleTap: () {
                      //En el doble tap debo deseleccionar en el caso en que ninguno sea selecionado entonces el color es el verdoso
                      //Tiene un if para que se tenga que pulsar por narices el seleccionado 2 veces para quitarse
                      //Antes pulsabas cualquier otro 2 veces y se quitaba
                      setState(() {
                        if (_idSeleccionado == a.id) {
                          _idSeleccionado = -1;
                        }
                      });
                    },
                    //En el caso que sea largo el id seleccionado es igual al del circulo que has pulsado
                    onLongPress: () {
                      setState(() {
                        _idSeleccionado = a.id!;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      //Aquí fui escribiendo circle hasta que me autocompletó esto el IDE
                      child: CircleAvatar(
                        //Es de color rosa si el id seleccionado es igual que el id del avatar del circulo en el caso contrario el verdoso
                        backgroundColor: _idSeleccionado == a.id
                            ? Color.fromRGBO(176, 32, 77, 1)
                            : Color.fromRGBO(14, 83, 98, 1),
                        //la imagen la hize más pequeña según mis gustos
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
