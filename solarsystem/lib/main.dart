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
            return SizedBox(
              height: 60,
              child: Row(
                spacing: 10,
                children: [
                  Column(
                    children: [
                      SizedBox(
                        height: 60,
                        width: 60,
                        child: Image.network(
                          planetas[index].imagen,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        Row(children: [Text(planetas[index].nombrePlaneta)]),
                        Row(children: [Container(color: Colors.red,child: Text(planetas[index].tamanio),)]),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return const SizedBox(height: 5.0, width: double.infinity);
          },
        ),
      ),
    );
  }
}
