import 'package:flutter/material.dart';

import 'mock_data.dart';

class Pantalladetalle extends StatelessWidget {
  const Pantalladetalle({super.key, required this._captura});

  final Captura _captura;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Title(color: Colors.black, child: Text("Detalle Captura")),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox.square(
            child: SizedBox(
              width: 200,
              height: 200,
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        Text(_captura.calidad),
                        Text(
                          obtenerPescadoPorId(_captura.tipoPescadoId).nombre
                              .toUpperCase(),
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: Text("${_captura.precioPorKg} €/kg"))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
