import 'package:flutter/material.dart';
import 'package:restoapp/PantallaProducto.dart';
import 'package:restoapp/Producto.dart';

void main() {
  runApp(RestoApp());
}

class RestoApp extends StatelessWidget {
  RestoApp({super.key});

  List<String> comida = ["Burger Clasic", "Pizza Pepperoni", "Tacos al pastor"];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text.rich(
            TextSpan(
              text: "RestoApp",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          actions: [
            Icon(Icons.shopping_cart, color: Colors.white),
            Icon(Icons.search, color: Colors.white),
            Icon(Icons.menu, color: Colors.white),
          ],
          backgroundColor: Colors.blue,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(4),
          itemCount: productos.length,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              leading: Image.network(
                productos[index].imagenURL,
                width: 50,
                height: 50,
              ),
              title: Text(productos[index].titulo),
              subtitle: Text(
                "${productos[index]
                    .descripcionCorta} - precio: ${productos[index].precio
                    .toStringAsFixed(2)}",
              ),
              trailing: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            PantallaProducto(producto: productos[index]),
                      ),
                    );
                  },
                  icon: Icon(Icons.arrow_right),
            ),);
          },
        ),
      ),
    );
  }
}
