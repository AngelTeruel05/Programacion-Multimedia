void main() {

  String frase = "HOLA MUNDO";

  print("Frase: $frase");

  if (frase == frase.toUpperCase()) {
    print("La frase está en mayúsculas.");
  } else if (frase == frase.toLowerCase()) {
    print("La frase está en minúsculas.");
  } else {
    print("La frase mezcla mayúsculas y minúsculas.");
  }

  String frase2 = '''
  Esto es un texto
  que ocupa varias
  líneas.
  ''';

  print(frase2);
}
