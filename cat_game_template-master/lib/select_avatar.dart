/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Crear y añadir elementos y estilos de un personaje. 
[] TODO: Crear el layout correspondiente para mostrar todos los personajes disponibles. 
[] TODO: Funcionalidad para seleccionar y quitar la selección de un personaje. 
[] TODO: Mostrar el mensaje cuando se selecciona un personaje. 
[] TODO: Funcionalidad del botón de la parte superior derecha.
[] TODO: Mi código es legible y está bien comentando.
 */
import 'package:cat_game/data/avatar.dart';
import 'package:cat_game/data/data_avatar.dart';
import 'package:material_ui/material_ui.dart';

class select_avatar extends StatefulWidget {
  const select_avatar({super.key, required this._numeroJugadores});
  final _numeroJugadores;
  @override
  State<select_avatar> createState() => _select_avatarState();
}

class _select_avatarState extends State<select_avatar> {
  //TODO: Usar wrap para apilar los circulos de los avatares

  final List<Avatar> _avatares = DataAvatar().toList();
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
          //pongo el iconito de carmelo porque no encuentro los guantes de boxeo
          IconButton(
            onPressed: null,
            icon: Icon(Icons.apple, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Wrap(
          direction: .vertical,
          children: [
            for (Avatar a in _avatares)
              CircleAvatar(child: Image.asset(a.image)),
          ],
        ),
      ),
    );
  }
}
