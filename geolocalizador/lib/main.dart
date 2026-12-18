import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const GeoLocalizador());
}

class GeoLocalizador extends StatefulWidget {
  const GeoLocalizador({super.key});

  @override
  State<GeoLocalizador> createState() => _GeoLocalizadorState();
}

class _GeoLocalizadorState extends State<GeoLocalizador> {
  // Guardamos el Future para no volver a pedir la posición en cada build.
  late Future<Position> position;

  @override
  void initState() {
    super.initState();
    position = _determinePosition();
  }

  Future<Position> _determinePosition() async {
    // Esta comprobación también es asíncrona, por eso esperamos su resultado.
    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('La localización está inactiva');
    }

    LocationPermission permiso = await Geolocator.checkPermission();
    if (permiso == LocationPermission.denied) {
      permiso = await Geolocator.requestPermission();
      if (permiso == LocationPermission.denied) {
        return Future.error('La localización ha sido denegada');
      }
    }

    if (permiso == LocationPermission.deniedForever) {
      return Future.error(
        'La localización ha sido permanentemente denegada. No podemos solicitar permisos.',
      );
    }

    return Geolocator.getCurrentPosition();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Geolocalizador')),
        body: Center(
          child: FutureBuilder<Position>(
            future: position,
            builder: (context, snapshot) {
              // Mientras el Future está trabajando, mostramos un indicador.
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }

              // Si Future.error(...) se ejecutó, el error llega aquí.
              if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              }

              // Si Future terminó correctamente, la Position está en snapshot.data.
              if (snapshot.hasData) {
                final Position posicion = snapshot.data!;
                return Text(
                  'Latitud: ${posicion.latitude}\n'
                  'Longitud: ${posicion.longitude}',
                  textAlign: TextAlign.center,
                );
              }

              // FutureBuilder necesita devolver un Widget en todos los casos.
              return const Text('No se recibió ninguna posición.');
            },
          ),
        ),
      ),
    );
  }
}
