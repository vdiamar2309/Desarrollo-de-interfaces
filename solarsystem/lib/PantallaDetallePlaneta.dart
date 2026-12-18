import 'package:material_ui/material_ui.dart';
import 'package:solarsystem/Planeta.dart';

class PantallaDetallePlaneta extends StatelessWidget {
  final Planeta planeta;

  const PantallaDetallePlaneta({
    super.key,
    required this.planeta,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(planeta.nombrePlaneta),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            SizedBox(
              height: 270,
              child: Image.network(
                planeta.imagen,
               ),
            ),
            const SizedBox(height: 24),
            Text(
              planeta.descripcion,
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
