import 'dart:math';

class suelo_cristal {
  final bool _resistente;
  final bool _roto=false;
  suelo_cristal({required this._resistente});
}


List<List<suelo_cristal>> inicializarPlataformas() {

  List<List<suelo_cristal>> plataformas = [];

  for (var i = 0; i < 8; i++) {
    bool b = Random().nextBool();
    List<suelo_cristal> fila = [
    suelo_cristal(resistente: b),
    suelo_cristal(resistente: !b)
    ];

    plataformas.add(fila);

  }
  return plataformas;
}
