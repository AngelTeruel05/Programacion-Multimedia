
import 'dart:convert';

enum Dia {
  lunes,
  martes,
  miercoles
}

void main() {

  // String a int
  String textoInt = "25";
  int numero = int.parse(textoInt);

  // String a double
  String textoDouble = "3.14";
  double decimal = double.parse(textoDouble);

  // String a bool
  String textoBool = "true";
  bool verdadero = bool.parse(textoBool);

  // String a List
  String textoLista = "[1, 2, 3]";
  List<dynamic> lista = jsonDecode(textoLista);

  // String a Map
  String textoMapa = '{"nombre":"Juan","edad":20}';
  Map<String, dynamic> mapa = jsonDecode(textoMapa);

  // String a Enum
  String textoDia = "lunes";
  Dia dia = Dia.values.byName(textoDia);

  // String a Set
  String textoSet = "[1, 2, 3, 4]";
  List<dynamic> listaTemporal = jsonDecode(textoSet);
  Set<dynamic> conjunto = listaTemporal.toSet();

  print("Entero: $numero");
  print("Decimal: $decimal");
  print("Booleano: $verdadero");
  print("Lista: $lista");
  print("Mapa: $mapa");
  print("Enum: $dia");
  print("Conjunto: $conjunto");
}
