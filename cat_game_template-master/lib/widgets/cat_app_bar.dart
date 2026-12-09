import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class cat_app_bar extends StatelessWidget {

  final String titulo;
  const cat_app_bar({super.key, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return AppBar(backgroundColor: Color.fromRGBO(239, 56, 103, 1),title: Text(titulo),);
  }
}

