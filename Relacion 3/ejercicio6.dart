
import 'dart:io';

void main() {
  stdout.write("Introduce una frase: ");
  String frase = stdin.readLineSync() ?? "";

  // Invertir el orden de las palabras
  List<String> palabras = frase.split(" ");
  List<String> palabrasInvertidas = palabras.reversed.toList();

  print("Palabras en orden contrario: ${palabrasInvertidas.join(" ")}");

  // Invertir todos los caracteres
  String caracteresInvertidos = frase.split("").reversed.join();

  print("Frase invertida: $caracteresInvertidos");

  // Comprobar si es un palíndromo
  String fraseLimpia = frase
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9áéíóúüñ]'), '');

  String fraseAlReves = fraseLimpia.split("").reversed.join();

  if (fraseLimpia == fraseAlReves) {
    print("La frase es un palíndromo.");
  } else {
    print("La frase no es un palíndromo.");
  }
}
