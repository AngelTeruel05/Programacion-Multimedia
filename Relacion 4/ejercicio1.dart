
import 'dart:io';
import 'examen_2025.dart';

void main() {
  print("Introduce la primera cadena:");
  String stringA = stdin.readLineSync()!;

  print("Introduce la segunda cadena:");
  String stringB = stdin.readLineSync()!;

  // Primera llamada: caseSensitive = false
  int resultado1 = distanciaHamming(
    stringA,
    stringB,
    false,
  );

  if (resultado1 == -1) {
    print("Error: las cadenas tienen distinta longitud.");
  } else {
    print("Distancia sin distinguir mayúsculas: $resultado1");
  }

  // Segunda llamada: caseSensitive = true por defecto
  int resultado2 = distanciaHamming(
    stringA,
    stringB,
  );

  if (resultado2 == -1) {
    print("Error: las cadenas tienen distinta longitud.");
  } else {
    print("Distancia distinguiendo mayúsculas: $resultado2");
  }
}
