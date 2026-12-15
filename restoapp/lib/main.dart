import 'package:flutter/material.dart';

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
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          actions: [
            Icon(Icons.shopping_cart, color: Colors.white),
            Icon(Icons.search, color: Colors.white),
            Icon(Icons.menu, color: Colors.white),
          ],
          backgroundColor: Colors.blue,
        ),
        body: ListView().build(context),
      ),
    );
  }
}
