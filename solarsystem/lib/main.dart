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
        body: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: ListView.separated(
            itemCount: planetas.length,
            itemBuilder: (BuildContext context, int index) {
              return SizedBox(
                height: 70,
                child: Row(
                  children: [
                    SizedBox(
                      width: 60,
                      height: 60,
                      child: Image.network(
                        planetas[index].imagen,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(planetas[index].nombrePlaneta),
                          const SizedBox(height: 4),
                          Text(planetas[index].tamanio),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_right),
                  ],
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return const SizedBox(height: 5.0, width: double.infinity);
            },
          ),
        ),
      ),
    );
  }
}
