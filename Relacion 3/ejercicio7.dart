import 'dart:io';

void main() {
  stdout.write("Introduce una frase: ");
  String frase = stdin.readLineSync() ?? "";

  stdout.write("Introduce una subcadena: ");
  String subcadena = stdin.readLineSync() ?? "";

  if (subcadena.isEmpty) {
    print("La subcadena no puede estar vacía.");
  } else if (frase.contains(subcadena)) {

    int primeraPosicion = frase.indexOf(subcadena);
    int ultimaPosicion = frase.lastIndexOf(subcadena);

    print("La subcadena está contenida en la frase.");
    print("Primera posición: $primeraPosicion");
    print("Última posición: $ultimaPosicion");

  } else {
    print("La subcadena no se encuentra en la frase.");
  }
}
