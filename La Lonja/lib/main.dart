import 'package:flutter/material.dart';
import 'package:lalonja/PantallaDetalle.dart';
import 'package:lalonja/mock_data.dart';

void main() {
  runApp(const LaLonja());
}

class LaLonja extends StatelessWidget {
  const LaLonja({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Lonja());
  }
}

class Lonja extends StatefulWidget {
  const Lonja({super.key});

  @override
  State<Lonja> createState() => _LonjaState();
}

class _LonjaState extends State<Lonja> {
  void cambiarColorCelda(int index) {
    if (index % 2 == 0) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Title(color: Colors.black, child: Text("La Lonja")),
        centerTitle: true,
        actions: [IconButton(onPressed: null, icon: Icon(Icons.change_circle))],
      ),
      body: ListView.builder(
        itemCount: mockCapturas.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: Image.asset(
              obtenerPescadoPorId(mockCapturas[index].tipoPescadoId).imagenUrl,
            ),
            title: Text(
              obtenerPescadoPorId(mockCapturas[index].tipoPescadoId).nombre,
            ),
            subtitle: Text(
              obtenerBarcoPorId(mockCapturas[index].barcoId).nombre,
            ),
            trailing: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        Pantalladetalle(captura: mockCapturas[index]),
                  ),
                );
              },
              icon: Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}
