import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(GeoLocalizador());
}

class GeoLocalizador extends StatefulWidget {
  GeoLocalizador({super.key});
  @override
  State<GeoLocalizador> createState() => _GeoLocalizadorState();
}

class _GeoLocalizadorState extends State<GeoLocalizador> {


  late bool serviceEnabled;
  late LocationPermission _permiso;
  late Position position;


  Future<Position> _determinePosition() async {
    if (!serviceEnabled) {
      return Future.error('La localización está inactiva');
    }
    _permiso = await Geolocator.checkPermission();
    if (_permiso == LocationPermission.denied) {
      _permiso = await Geolocator.requestPermission();
      if (_permiso == LocationPermission.denied) {
        return Future.error('La localización ha sido denegada');
      }
    }
    if (_permiso == LocationPermission.deniedForever) {
      return Future.error(
        'La localización ha sido permanentemente denegada no podemos solicitar permisos',
      );
    }
    return await Geolocator.getCurrentPosition();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
      )
    );
  }
}
