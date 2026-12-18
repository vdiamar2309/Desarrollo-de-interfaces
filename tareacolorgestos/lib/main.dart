import 'package:material_ui/material_ui.dart';

void main() {
  for (var i = 1; i < 6; i++) {
    lista.add("color$i");
  }
  runApp(miApp());
}

class miApp extends StatefulWidget {
  const miApp({super.key});

  @override
  State<miApp> createState() => _miAppState();
}

class _miAppState extends State<miApp> {
  Color c = Colors.white;

  void cambiarColor(PointerEvent event) {
    setState(() {
      c = Colors.white60;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: ListView.builder(
          itemCount: lista.length,
          itemBuilder: (context, index) {
            return Listener(
              onPointerHover: ((event) => cambiarColor(event)),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      color: c,
                      height: 50,
                      child: Text(lista[index]),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

List<String> lista = ["azul", "rojo", "verde", "amarillo", "rosa", "..."];
