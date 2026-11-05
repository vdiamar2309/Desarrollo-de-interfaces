import 'package:flutter/material.dart';

import 'Producto.dart';

class PantallaProducto extends StatelessWidget {
  const PantallaProducto({super.key, required this.producto});

  final Producto producto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detalle del Producto",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.favorite, color: Colors.white),
                Text("Favorito", style: TextStyle(color: Colors.white)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart, color: Colors.white),
                Text("Ordenar", style: TextStyle(color: Colors.white)),
              ],
            ),
          ],
        ),
      ),
      // Cuerpo principal hecho con una Column básica
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, // Estira los elementos a lo ancho
        children: [
          // 1. La imagen fija arriba ocupando todo el ancho
          SizedBox(
            height: 220,
            child: Image.network(
              producto.imagenURL,
              fit: BoxFit.cover, // Hace que la foto rellene el espacio sin deformarse
            ),
          ),

          // 2. Textos y detalles debajo ordenados de forma sencilla
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título y precio en una fila simple
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      producto.titulo,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "\$${producto.precio}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Descripción del producto
                Text(
                  producto.descripcion,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}