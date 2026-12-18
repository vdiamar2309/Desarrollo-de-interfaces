import 'dart:math';

void main() {
  PanelCristal pc = PanelCristal();
  print('${pc._a} ${pc._b}');
}

class PanelCristal {
  final bool _roto = false;
  final bool _a = Random().nextBool();
  late final bool _b = !_a;
  PanelCristal();
}
