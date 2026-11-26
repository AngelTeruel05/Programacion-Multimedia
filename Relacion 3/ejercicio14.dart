import 'dart:io';
import 'common.dart';

void main() {

  Map<String, String> grupo = {
    "Pepe": "111111111",
    "María": "222222222",
    "Ana": "333333333"
  };

  int opcion = 0;

  while (opcion != 5) {

    opcion = menu(
      """
      MENU GRUPO WHATSAPP
      1. Incluir persona
      2. Eliminar persona
      3. Buscar persona
      4. Mostrar componentes del grupo
      5. Salir
      """,
      1,
      5
    );

    switch (opcion) {

      case 1:
        stdout.write("Introduce el nombre: ");
        String nombre = stdin.readLineSync()!;

        stdout.write("Introduce el teléfono: ");
        String telefono = stdin.readLineSync()!;

        if (!grupo.containsKey(nombre)) {
          grupo.putIfAbsent(nombre, () => telefono);
          print("Persona añadida correctamente.");
        } else {
          print("Esa persona ya existe.");
        }
        break;

      case 2:
        stdout.write("Introduce el nombre a eliminar: ");
        String nombre = stdin.readLineSync()!;

        if (grupo.containsKey(nombre)) {
          grupo.remove(nombre);
          print("Persona eliminada.");
        } else {
          print("Esa persona no existe.");
        }
        break;

      case 3:
        stdout.write("Introduce el nombre a buscar: ");
        String nombre = stdin.readLineSync()!;

        if (grupo.containsKey(nombre)) {
          print("Nombre: $nombre");
          print("Teléfono: ${grupo[nombre]}");
        } else {
          print("La persona no se encuentra en el grupo.");
        }
        break;

      case 4:
        print("Componentes del grupo:");

        if (grupo.isEmpty) {
          print("El grupo está vacío.");
        } else {
          print("Personas: ${grupo.keys}");
          print("Teléfonos: ${grupo.values}");

          print("Total de personas: ${grupo.length}");

          print("Listado completo:");

          for (var entrada in grupo.entries) {
            print("${entrada.key}: ${entrada.value}");
          }
        }
        break;

      case 5:
        print("Saliendo del programa...");
        break;
    }
  }
}
