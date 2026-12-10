import 'package:cat_game/data/data_avatar.dart';
import 'package:material_ui/material_ui.dart';

class slider_jugadores extends StatefulWidget {
  const new({super.key});

  @override
  State<slider_jugadores> createState() => _slider_jugadoresState();
}

class _slider_jugadoresState extends State<slider_jugadores> {
  double _numeroJugadores = 1;
  final double maxJugadores = DataAvatar.rawData.length.toDouble();

  @override
  Widget build(BuildContext context) {
    return Slider(
      max: maxJugadores,
      divisions: maxJugadores.toInt(),
      label: "${_numeroJugadores.round()+1}",
      onChanged: (double value) {
        setState(() {
          _numeroJugadores = value;
        });
      },
      value: _numeroJugadores,
    );
  }
}
