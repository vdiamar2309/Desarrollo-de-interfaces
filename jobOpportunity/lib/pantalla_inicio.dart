// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';

class pantalla_inicio extends StatefulWidget {
  const pantalla_inicio({super.key});

  @override
  State<pantalla_inicio> createState() => _pantalla_inicioState();
}

class _pantalla_inicioState extends State<pantalla_inicio> {
  final miControlador = TextEditingController();
  final miControlador2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            height: 240,
            width: 240,
            child: Image.network(
              "https://docs.flutter.dev/assets/images/dash/early-dash-sketches3.jpg",
              fit: BoxFit.cover,
            ),
          ),

          //Mete aquí el formulario
          Center(
            child: CupertinoFormSection.insetGrouped(
              children: [
                CupertinoTextFormFieldRow(
                  controller: miControlador,
                  prefix: const Text('Usuario  '),
                  placeholder: "Usuario",
                  validator: (String? value) {
                    return (value == null)
                        ? "Usuario es un parámetro obligatorio"
                        : null;
                  },
                ),
                CupertinoTextFormFieldRow(
                  controller: miControlador2,
                  prefix: const Text('Contraseña  '),
                  placeholder: "Contraseña",
                  validator: (String? value) {
                    return (value == null) ? "Introduce la contraseña" : null;
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
