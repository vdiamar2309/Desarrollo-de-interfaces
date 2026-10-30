import 'package:flutter/material.dart';

void main() {
  runApp( RestoApp());
}

class RestoApp extends StatelessWidget {
    RestoApp({super.key});

  List<String> comida = ["Burger Clasic","Pizza Pepperoni","Tacos al pastor"];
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
            IconButton(
              onPressed: null,
              icon: Icon(Icons.shopping_cart),
              color: Colors.white,
            ),
            IconButton(
              onPressed: null,
              icon: Icon(Icons.search),
              color: Colors.white,
            ),
            IconButton(
              onPressed: null,
              icon: Icon(Icons.menu),
              color: Colors.white,
            ),
          ],
          backgroundColor: Colors.blue,
        ),

      ),
    );
  }
}
