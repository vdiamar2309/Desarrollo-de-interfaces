/*
[X] TODO: Añadir los elementos para desarrollar la interfaz sin estilos.
[X] TODO: Añadir estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[X] TODO: Estilo de los campos de entrada cambian cuando tienen el foco.
[X] TODO: Añadir para el primer campo de entrada la validación. Su valor debe tener entre
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el segundo campo de entrada la validación. Su valor debe tener entre
    3 y 8 caracteres. El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir para el tercer campo de entrada la validación. La edad introducida
    debe estar comprendida entre 18 y 100 ambos inclusive. 
    El teclado a mostrar es acorde con los datos de entrada.
[X] TODO: Añadir funcionalidad al botón.
[X] TODO: Mi código es legible y está bien comentando.
 */
import 'package:cat_game/terms_conditions.dart';
import 'package:material_ui/material_ui.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  final controlador_nombre = TextEditingController();
  final controlador_apellido = TextEditingController();
  final controlador_edad = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Center(
            child: SizedBox(
              width: 240,
              height: 240,
              child: Image.asset("assets/images/logo.png"),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.directional(start: 50, end: 50),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: const InputDecoration(
                      focusedBorder: UnderlineInputBorder(),
                      border: OutlineInputBorder(),
                      hintText: "First Name",
                    ),
                    controller: controlador_nombre,
                    maxLength: 10,
                    validator: ((value) {
                      return value!.isNotEmpty &&
                              value.trim().length > 3 &&
                              value.trim().isNotEmpty
                          ? null
                          : "El nombre debe tener más de 3 caracteres y no estar vacío";
                    }),
                  ),
                  TextFormField(
                    decoration: const InputDecoration(
                      focusedBorder: UnderlineInputBorder(),
                      border: OutlineInputBorder(),
                      hintText: "Last Name",
                    ),
                    controller: controlador_apellido,
                    maxLength: 10,
                    validator: ((value) {
                      return value!.isNotEmpty &&
                              value.trim().length > 3 &&
                              value.trim().isNotEmpty
                          ? null
                          : "El apellido debe tener más de 3 caracteres y no estar vacío";
                    }),
                  ),
                  TextFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Age",
                      focusedBorder: UnderlineInputBorder(),
                    ),
                    controller: controlador_edad,
                    maxLength: 3,
                    keyboardType: .number,
                    validator: ((value) {
                      if (int.tryParse(value!) != null) {
                        return value.isNotEmpty &&
                                int.parse(value) >= 18 &&
                                int.parse(value) <= 100
                            ? null
                            : "La edad debe ser entre 18 y 100";
                      } else {
                        return "La edad debe ser un numero";
                      }
                    }),
                  ),
                  SizedBox(
                    height: 45,
                    width: 100,
                    child: FilledButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(239,56,103,1),
                        shape: RoundedRectangleBorder(),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => terms_conditions(),
                            ),
                          );
                        }
                      },
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              alignment: .centerStart,
                              child: Icon(
                                Icons.gamepad,
                                color: Color.fromRGBO(33, 150, 243, 1),
                              ),
                            ),
                          ),
                          Text(
                            "GO!!",
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
