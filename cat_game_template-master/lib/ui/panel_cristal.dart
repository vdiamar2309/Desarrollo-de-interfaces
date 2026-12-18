import 'dart:math';

class PanelCristal {
  final bool roto = false;
  final bool seRompe;
  final int index;
  PanelCristal({required this.seRompe, required this.index});
}

List<List<PanelCristal>> inicializarListaPaneles() {
  List<List<PanelCristal>> paneles = [];
  for (int i = 0; i < 8; i++) {
    PanelCristal panel1 = PanelCristal(seRompe: Random().nextBool(), index: i);
    PanelCristal panel2 = PanelCristal(seRompe: !panel1.seRompe, index: i);
    paneles.add([panel1, panel2]);
  }
  return paneles;
}
