// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:jobopportunity/busca_trabajo.dart';

class pantalla_inicio extends StatefulWidget {
  const pantalla_inicio({super.key});

  @override
  State<pantalla_inicio> createState() => _pantalla_inicioState();
}

class _pantalla_inicioState extends State<pantalla_inicio> {
  final controlador_contrasenia = TextEditingController();
  final controlador_usuario = TextEditingController();
  final _formKey = GlobalKey<FormState>();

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
              child: Form(
                key: _formKey,
                child: CupertinoFormSection.insetGrouped(
                  children: [
                    CupertinoTextFormFieldRow(
                      controller: controlador_usuario,
                      prefix: const Text('Usuario  '),
                      placeholder: "Usuario",
                      validator: (String? value) {
                        return (value == null || value.trim().isEmpty)
                            ? "Introduce un usuario"
                            : null;
                      },
                    ),
                    CupertinoTextFormFieldRow(
                      obscureText: true,
                      controller: controlador_contrasenia,
                      prefix: const Text('Contraseña  '),
                      placeholder: "Contraseña",
                      validator: (String? value) {
                        return (value == null || value.trim().isEmpty)
                            ? "Introduce una Contraseña"
                            : null;
                      },
                    ),
                    CupertinoButton.filled(
                      child: const Text("Entrar"),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => busca_trabajo(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
