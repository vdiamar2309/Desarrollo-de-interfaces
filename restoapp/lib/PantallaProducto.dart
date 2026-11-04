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
          spacing: 30,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Row(children: [Icon(Icons.favorite)]),
                Row(children: [Text("Favoritos")]),
              ],
            ),
            Column(
              children: [
                Row(children: [Icon(Icons.shopping_cart)]),
                Row(children: [Text("Ordenar")]),
              ],
            ),
          ],
        ),
      ),
      body: Row(
        children: [
          Expanded(flex: 1, child: Image.network(producto.imagenURL,alignment: Alignment.topCenter,)),
          Row(mainAxisAlignment: MainAxisAlignment.end,
            children: [
            Text("${producto.titulo} - ${producto.precio}€"),
            Container(alignment: Alignment.topCenter, child: Text(producto.descripcion))
          ],)
        ],
      ),
    );
  }
}
