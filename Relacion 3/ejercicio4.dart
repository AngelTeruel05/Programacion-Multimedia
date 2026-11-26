enum Dia {
  lunes,
  martes,
  miercoles
}

void main() {

  String texto = "El valor es: ";

  int numero = 25;
  double decimal = 3.14;
  bool verdadero = true;

  List<int> lista = [1, 2, 3];

  Map<String, int> mapa = {
    "Juan": 20,
    "Ana": 25
  };

  Dia dia = Dia.lunes;

  Set<int> conjunto = {1, 2, 3, 4};

  print(texto + numero.toString());
  print(texto + decimal.toString());
  print(texto + verdadero.toString());
  print(texto + lista.toString());
  print(texto + mapa.toString());
  print(texto + dia.toString());
  print(texto + conjunto.toString());
}
