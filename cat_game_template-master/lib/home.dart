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
    // SingleCHildScrollView para evitar problemas de altura
    return SingleChildScrollView(
      child: Column(
        children: [
          //Pongo la imagen en un Center arriba del tödo
          Center(
            child: SizedBox(
              width: 240,
              height: 240,
              child: Image.asset("assets/images/logo.png"),
            ),
          ),
          //El padding para que no esté pegado a los bordes de la aplicación
          Padding(
            padding: EdgeInsetsGeometry.directional(start: 50, end: 50),
            //El hijo del padding es un formulario y la key una que he creado yo para luego al pulsar el botón haga el verificado del formulario
            //Aunque podría haber puesto el autovalidate en cada TextField
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  //Input de texto
                  TextFormField(
                    //Con la decoración de que sea rectangular y en el foco cambie a lo especificado
                    decoration: const InputDecoration(
                      focusedBorder: UnderlineInputBorder(),
                      border: OutlineInputBorder(),
                      //El hint
                      hintText: "First Name",
                    ),
                    //Controlador
                    controller: controlador_nombre,
                    //Tamaño maximo
                    maxLength: 10,
                    //En el caso que el valor no esté vacio sea más de 3 caracteres ignorando espacios al principio y al final
                    //Y no sea nulo pues no muestra nada cuando lo verifica en el caso contrario devuelve el mensaje en pantalla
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
                  //Misma decoración
                  TextFormField(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Age",
                      focusedBorder: UnderlineInputBorder(),
                    ),
                    controller: controlador_edad,
                    //Un maximo de 3
                    maxLength: 3,
                    //El tipo de teclado de numeros
                    keyboardType: .number,
                    //Si es nulo o es un caracter y no es capaz de parsearlo va a dar el mensaje de error
                    validator: ((value) {
                      //En el caso que sea igual o mayor 18 o igual o menor 100 nulo
                      //En el caso contrario muestra el mensaje de error de la edad (He puesto el if else corto con el ide)
                      return int.tryParse(value!) != null
                          ? value.isNotEmpty &&
                                    int.parse(value) >= 18 &&
                                    int.parse(value) <= 100
                                ? null
                                : "La edad debe ser entre 18 y 100"
                          : "La edad debe ser un numero";
                    }),
                  ),
                  //Un botón con ese tamaño
                  SizedBox(
                    height: 45,
                    width: 100,
                    child: FilledButton(
                      //El estilo con el color rosita y que sea rectangular
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromRGBO(239, 56, 103, 1),
                        shape: RoundedRectangleBorder(),
                      ),
                      //En el caso de ser pulsado lo valida si es valido pone la pantalla de términos y condiciones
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
                      //El Go y el icono del gamepad en azul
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
                          Text("GO!!", style: TextStyle(color: Colors.black)),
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
