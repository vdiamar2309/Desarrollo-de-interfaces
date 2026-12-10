/*
[] TODO: Añadir elementos y estilos de la cabecera. 
[] TODO: Añadir elementos y estilos para que la interfaz sea identica a la reflejada en la
    documentación.
[] TODO: Incluir flutter_lorem (paquete) para generar el texto. 10 parrafos y 1000 palabras. 
[] TODO: El botón aparece cuando el usuario lee el contenido completo del texto. 
[] TODO: Funcionalidad del slider.
[] TODO: Mi código es legible y está bien comentando.
 */
import 'package:material_ui/material_ui.dart';

class terms_conditions extends StatelessWidget {
  const terms_conditions({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(176,32,77, 1),
        title: Center(
          child: Text(
            "Términos y Condiciones",
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [IconButton(onPressed: null, icon: Icon(Icons.gamepad,color: Color.fromRGBO(239,56,103, 1)))],
      ),
      body: SingleChildScrollView(
        child: Column(children: []),
      ),
    );
  }
}
