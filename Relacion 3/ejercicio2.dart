
import 'dart:math';
import 'common.dart';

void main() {
  Random random = Random();

  int numeroSecreto = random.nextInt(100) + 1;
  int numeroUsuario = 0;
  int intentos = 0;

  print("ADIVINA EL NÚMERO");
  print("Estoy pensando en un número entre 1 y 100.");

  while (numeroUsuario != numeroSecreto) {

    numeroUsuario = inputInt("Introduce un número entre 1 y 100: ");

    if (numeroUsuario < 1 || numeroUsuario > 100) {
      print("El número debe estar entre 1 y 100.");
    } else {
      intentos++;

      if (numeroUsuario > numeroSecreto) {
        print("Te pasaste.");
      } else if (numeroUsuario < numeroSecreto) {
        print("Te quedaste corto.");
      } else {
        print("¡Felicidades! Has acertado.");
        print("Has necesitado $intentos intentos.");
      }
    }
  }
}
