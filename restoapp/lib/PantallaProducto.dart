import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:restoapp/Producto.dart';

class PantallaProducto extends StatelessWidget {
  const PantallaProducto({super.key, required this.producto});

  final Producto producto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text.rich(
          TextSpan(
            text: "RestoApp",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(CupertinoIcons.back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
        backgroundColor: Colors.blue,
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        child: Row(
          spacing: 16.0,
          children: [
            Column(children: [Icon(Icons.favorite), Text("Favoritos")]),
            Column(children: [Icon(Icons.shopping_cart), Text("Ordenar")]),
          ],
        ),
      ),
    );
  }
}
