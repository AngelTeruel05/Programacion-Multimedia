
import 'examen_2025.dart';

void main() {
  // 1. Crear una pila de tamaño 10
  Pila miPila = Pila(10);

  // 2. Insertar un 5
  int? resultado1 = miPila.push(5);

  if (resultado1 == null) {
    print("Se ha insertado el 5 correctamente.");
  } else {
    print("No se ha podido insertar el 5.");
  }

  // 3. Insertar un 3
  int? resultado2 = miPila.push(3);

  if (resultado2 == null) {
    print("Se ha insertado el 3 correctamente.");
  } else {
    print("No se ha podido insertar el 3.");
  }

  // 4. Mostrar el número de elementos
  print("Número de elementos: ${miPila.items}");

  // 5. Extraer un elemento
  int? elemento = miPila.pop();

  if (elemento != null) {
    print("Elemento extraído: $elemento");
  } else {
    print("La pila está vacía.");
  }

  // 6. Mostrar el número de elementos
  print("Número de elementos: ${miPila.items}");

  // 7. Mostrar la pila completa
  print("Contenido de la pila: ${miPila.getPila()}");
}
