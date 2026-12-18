class Planeta {
  Planeta({
    required this.imagen,
    required this.nombrePlaneta,
    required this.descripcion,
    required this.tamanio,
  });

  String nombrePlaneta;
  String descripcion;
  String tamanio;
  String imagen;
}
//Le dije a la IA que mirara el link y lo rellenara

final List<Planeta> planetas = [
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2024/03/pia15162-mercury-basins-messenger-16x9-1.jpg',
    nombrePlaneta: 'Mercurio',
    descripcion:
        'Es el planeta más cercano al Sol y el más pequeño del sistema solar.',
    tamanio: 'El más pequeño (8.º en tamaño) · diámetro ≈ 4.879 km',
  ),
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2024/03/venus-mariner-10-pia23791-fig2-16x9-1.jpg',
    nombrePlaneta: 'Venus',
    descripcion: 'Es el segundo planeta desde el Sol.',
    tamanio: '6.º en tamaño · diámetro ≈ 12.104 km',
  ),
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2024/03/blue-marble-apollo-17-16x9-1.jpg',
    nombrePlaneta: 'Tierra',
    descripcion: 'Nuestro planeta es el tercero desde el Sol.',
    tamanio: '5.º en tamaño · diámetro ≈ 12.742 km',
  ),
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2024/03/mars-full-globe-16x9-1.jpg',
    nombrePlaneta: 'Marte',
    descripcion: 'Es el cuarto planeta desde el Sol.',
    tamanio: '7.º en tamaño · diámetro ≈ 6.779 km',
  ),
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2024/03/jupiter-marble-pia22946-16x9-1.jpg',
    nombrePlaneta: 'Júpiter',
    descripcion: 'Es el quinto planeta desde el Sol y un gigante gaseoso, sin superficie sólida.',
    tamanio: 'El más grande (1.º en tamaño) · diámetro ≈ 139.820 km',
  ),
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2023/05/saturn-farewell-pia21345-sse-banner-1920x640-1.jpg',
    nombrePlaneta: 'Saturno',
    descripcion: 'Es el sexto planeta desde el Sol y un gigante gaseoso, sin superficie sólida.',
    tamanio: '2.º en tamaño · diámetro ≈ 116.460 km',
  ),
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2024/03/uranus-pia18182-16x9-1.jpg',
    nombrePlaneta: 'Urano',
    descripcion: 'Es el séptimo planeta desde el Sol y un gigante de hielo, sin superficie sólida.',
    tamanio: '3.º en tamaño · diámetro ≈ 50.724 km',
  ),
  Planeta(
    imagen: 'https://science.nasa.gov/wp-content/uploads/2024/03/pia01492-neptune-full-disk-16x9-1.jpg',
    nombrePlaneta: 'Neptuno',
    descripcion:
        'Es el octavo planeta y el más lejano del Sol; es un gigante de hielo.',
    tamanio: '4.º en tamaño · diámetro ≈ 49.244 km',
  ),
];
