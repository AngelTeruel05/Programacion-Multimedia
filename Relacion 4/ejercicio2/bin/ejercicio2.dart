
class Restaurant {

  // Constructor
  Restaurant({
    required this.name,
    required this.cuisine,
    required this.ratings,
  });

  // Atributos
  final String name;
  final String cuisine;
  final List<double> ratings;

  // Obtener el número de valoraciones
  int numeroRatings() {
    return ratings.length;
  }

  // Añadir una valoración
  void anadirRating(double rating) {
    ratings.add(rating);
  }

  // Añadir varias valoraciones
  void anadirRatings(List<double> nuevosRatings) {
    ratings.addAll(nuevosRatings);
  }

  // Calcular la media de las valoraciones
  double ratingMedio() {
    if (ratings.isEmpty) {
      return 0;
    }

    double suma = 0;

    for (double rating in ratings) {
      suma += rating;
    }

    return suma / ratings.length;
  }

  // Mostrar información del restaurante
  @override
  String toString() {
    return 'Restaurante: $name\n'
        'Tipo de cocina: $cuisine\n'
        'Valoraciones: $ratings\n'
        'Número de valoraciones: ${numeroRatings()}\n'
        'Valoración media: ${ratingMedio().toStringAsFixed(2)}';
  }
}

void main() {

  // Crear restaurante
  Restaurant restaurante = Restaurant(
    name: 'La Trattoria',
    cuisine: 'Italiana',
    ratings: [4.5, 3.8, 5.0],
  );

  // Mostrar información inicial
  print('INFORMACIÓN INICIAL');
  print(restaurante);

  // Añadir una valoración
  restaurante.anadirRating(4.0);

  print('\nDESPUÉS DE AÑADIR UNA VALORACIÓN');
  print(restaurante);

  // Añadir varias valoraciones
  restaurante.anadirRatings([3.5, 4.8, 5.0]);

  print('\nDESPUÉS DE AÑADIR VARIAS VALORACIONES');
  print(restaurante);

}
