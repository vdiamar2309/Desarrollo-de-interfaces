import 'dart:math';

class PanelCristal {
  final bool roto = false;
  final bool seRompe;
  PanelCristal({required this.seRompe});
  
}

List<List<PanelCristal>> inicializarListaPaneles(){
  List <List<PanelCristal>> paneles = [];
  for (int i = 0; i < 8; i++) {
    PanelCristal panel1 = new PanelCristal(seRompe: Random().nextBool());
    PanelCristal panel2 = new PanelCristal(seRompe: !panel1.seRompe);
    paneles.add([panel1, panel2]);
  }
  return paneles;
}