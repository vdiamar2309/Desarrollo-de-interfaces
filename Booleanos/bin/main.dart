import 'dart:math';

import 'package:collection/collection.dart';

void main() {
  List <List<PanelCristal>> paneles = [];
  for (int i = 0; i < 8; i++) {
    PanelCristal panel1 = new PanelCristal(seRompe: Random().nextBool());
    PanelCristal panel2 = new PanelCristal(seRompe: !panel1._seRompe);
    paneles.add([panel1, panel2]);
  }


}

class PanelCristal {
  final bool _roto = false;
  final bool _seRompe;
  PanelCristal({required this._seRompe});
}
