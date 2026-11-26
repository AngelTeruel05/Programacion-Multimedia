import 'dart:io';
import 'common.dart';

void main() {

  List<String> colores = ["rojo", "verde", "azul"];

  int opcion = 0;

  while (opcion != 5) {

    opcion = menu(
      """
      MENU DE COLORES
      1. Incluir color
      2. Eliminar color
      3. Buscar color
      4. Mostrar lista de colores
      5. Salir
      """,
      1,
      5
    );

    switch (opcion) {

      case 1:
        stdout.write("Introduce el color: ");
        String color = stdin.readLineSync()!.toLowerCase();

        if (!colores.contains(color)) {
          colores.add(color);
          print("Color añadido correctamente.");
        } else {
          print("Ese color ya existe.");
        }
        break;

      case 2:
        stdout.write("Introduce el color a eliminar: ");
        String color = stdin.readLineSync()!.toLowerCase();

        int posicion = colores.indexOf(color);

        if (posicion != -1) {
          colores.removeAt(posicion);
          print("Color eliminado.");
        } else {
          print("El color no existe.");
        }
        break;

      case 3:
        stdout.write("Introduce el color a buscar: ");
        String color = stdin.readLineSync()!.toLowerCase();

        int posicion = colores.indexOf(color);

        if (posicion != -1) {
          print("El color se encuentra en la posición $posicion.");
        } else {
          print("El color no está en la lista.");
        }
        break;

      case 4:
        print("Lista de colores:");

        if (colores.isEmpty) {
          print("La lista está vacía.");
        } else {
          print(colores);
          print("Número de colores: ${colores.length}");
        }
        break;

      case 5:
        print("Saliendo del programa...");
        break;
    }
  }
}
