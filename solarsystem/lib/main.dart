import 'package:material_ui/material_ui.dart';
import 'package:solarsystem/Planeta.dart';

void main() {
  runApp(const SolarSystem());
}

class SolarSystem extends StatelessWidget {
  const SolarSystem({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: ListView.separated(
          itemCount: planetas.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              height: 30,
              color: Colors.black,
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(
              height: 1.0,
              width: double.infinity,
            );
          },
        ),
      ),
    );
  }
}
