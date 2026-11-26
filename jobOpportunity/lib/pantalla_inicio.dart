// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

class pantalla_inicio extends StatefulWidget {
  const pantalla_inicio({super.key});

  @override
  State<pantalla_inicio> createState() => _pantalla_inicioState();
}

class _pantalla_inicioState extends State<pantalla_inicio> {
  final miControlador = TextEditingController();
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
                child: Container(
                  color: CupertinoColors.destructiveRed,
                  width: 300,
                  height: 300,
                  child: Column(
                    children: [
                      Row(
                        //
                        children: [
                          //
                          TextField(
                            controller: miControlador,
                            cursorWidth: 2,
                          )
                          //
                        ],
                        //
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
