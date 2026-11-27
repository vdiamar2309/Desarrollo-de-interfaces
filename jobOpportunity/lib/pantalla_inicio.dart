// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';

class pantalla_inicio extends StatefulWidget {
  const pantalla_inicio({super.key});

  @override
  State<pantalla_inicio> createState() => _pantalla_inicioState();
}

class _pantalla_inicioState extends State<pantalla_inicio> {
  final controlador_contrasenia = TextEditingController();
  final controlador_usuario = TextEditingController();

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
          Center(
            child: SizedBox(
              width: 500,
              child: CupertinoFormSection.insetGrouped(
                children: [
                  Text('Usuario', maxLines: 1, overflow: TextOverflow.ellipsis),
                  CupertinoTextFormFieldRow(
                    controller: controlador_usuario,
                    prefix: const Text(''),
                    placeholder: "Usuario",
                    validator: (String? value) {
                      return (value == null) ? "Introduce la contraseña" : null;
                    },
                  ), Text('Contraseña', overflow: TextOverflow.ellipsis),
                  CupertinoTextFormFieldRow(
                    controller: controlador_contrasenia,
                    prefix: const Text(''),
                    placeholder: "Contraseña",
                    validator: (String? value) {
                      return (value == null) ? "Introduce la contraseña" : null;
                    },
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
