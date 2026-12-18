import 'package:flutter/cupertino.dart';

class Producto {
  String titulo;
  String descripcionCorta;
  String descripcion;
  String imagenURL;
  double precio;

  Producto({
    required this.titulo,
    required this.descripcionCorta,
    required this.descripcion,
    required this.imagenURL,
    required this.precio,
  });
}

List<Producto> productos = [
  Producto(
    titulo: "Burger",
    descripcionCorta: "Hamburguesa clásica",
    descripcion:
        "Hamburguesa clásica con carne de res, lechuga, tomate y mayonesa",
    imagenURL: "https://plus.unsplash.com/premium_photo-1683619761468-b06992704398?q=80&w=730&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
    precio: 3.0,
  ),
  Producto(
    titulo: "Pizza Pepperoni",
    descripcionCorta: "Pizza tradicional",
    descripcion: "Deliciosa pizza mediana con doble ración de pepperoni, queso mozzarella fundido y salsa de tomate casera",
    imagenURL:
        "https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500",
    precio: 8.5,
  ),
  Producto(
    titulo: "Papas Fritas",
    descripcionCorta: "Patatas crujientes",
    descripcion: "Porción grande de papas fritas doradas y crujientes, acompañadas de salsa kétchup y aderezo de la casa",
    imagenURL:
        "https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=500",
    precio: 2.5,
  ),
  Producto(
    titulo: "Hot Dog",
    descripcionCorta: "Perrito caliente especial",
    descripcion: "Salchicha jugosa en pan tierno con papas hilo, tocino crujiente, mayonesa, mostaza y salsa de piña",
    imagenURL:
        "https://images.unsplash.com/photo-1619740455993-9e612b1af08a?w=500",
    precio: 2.8,
  ),
  Producto(
    titulo: "Pollo Crispy",
    descripcionCorta: "Tiras de pollo empanizado",
    descripcion: "Crujientes tiras de pechuga de pollo empanizadas con especias secretas, servidas con salsa agridulce",
    imagenURL:
        "https://images.unsplash.com/photo-1562967914-608f82629710?w=500",
    precio: 5.0,
  ),
  Producto(
    titulo: "Milkshake de Fresa",
    descripcionCorta: "Batido cremoso",
    descripcion: "Refrescante batido de helado de fresa natural, leche fría, cubierto con crema batida y jarabe de frutos rojos",
    imagenURL:
        "https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=500",
    precio: 3.5,
  ),
];
