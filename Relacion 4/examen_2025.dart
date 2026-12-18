
library examen_2025;

// EJERCICIO 1: DISTANCIA HAMMING

//Los [] no es un array, significa que es un parámetro opcional
int distanciaHamming(
  String stringA,
  String stringB, [
  bool caseSensitive = true,
]) {
  // Comprobar que las cadenas tienen la misma longitud
  if (stringA.length != stringB.length) {
    return -1;
  }

  // Si no distingue mayúsculas y minúsculas
  if (!caseSensitive) {
    stringA = stringA.toLowerCase();
    stringB = stringB.toLowerCase();
  }

  int distancia = 0;

  // Comparar carácter por carácter
  for (int i = 0; i < stringA.length; i++) {
    if (stringA[i] != stringB[i]) {
      distancia++;
    }
  }

  return distancia;
}


// EJERCICIO 2: ES SUBLISTA

bool esSublista(List<int> lista, List<int> sublista) {
  // Si la sublista es mayor, no puede estar incluida
  if (sublista.length > lista.length) {
    return false;
  }

  // Una lista vacía siempre es sublista
  if (sublista.isEmpty) {
    return true;
  }

  // Buscar la sublista respetando el orden
  for (int i = 0; i <= lista.length - sublista.length; i++) {
    bool encontrada = true;

    for (int j = 0; j < sublista.length; j++) {
      if (lista[i + j] != sublista[j]) {
        encontrada = false;
        break;
      }
    }

    if (encontrada) {
      return true;
    }
  }

  return false;
}


// EJERCICIO 3: CLASE PILA

class Pila {
  // Atributos privados
  List<int> _pila = [];
  int _longitud;
  int _items = 0;

  // Constructor
  Pila(this._longitud);

  // Método push
  int? push(int elemento) {
    if (_items >= _longitud) {
      return null;
    }

    _pila.add(elemento);
    _items++;

    return null;
  }

  // Método pop
  int? pop() {
    if (_items == 0) {
      return null;
    }

    _items--;

    return _pila.removeLast();
  }

  // Método getPila
  List<int> getPila() {
    return List.from(_pila);
  }

  // Obtener número de elementos
  int get items => _items;

  // Obtener tamaño máximo
  int get longitud => _longitud;
}
