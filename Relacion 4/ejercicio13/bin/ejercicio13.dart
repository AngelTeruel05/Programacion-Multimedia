
class Fraccion {
  int numerador;
  int denominador;

  Fraccion(this.numerador, this.denominador) {
    if (denominador == 0) {
      throw ArgumentError('El denominador no puede ser cero.');
    }

    if (denominador < 0) {
      numerador = -numerador;
      denominador = -denominador;
    }
  }

  @override
  String toString() => '$numerador/$denominador';
}

// Mixin genérico para comparar objetos.
mixin Comparable<T> {
  int comparar(T otra);

  bool esMayorQue(T otra) => comparar(otra) > 0;

  bool esMenorQue(T otra) => comparar(otra) < 0;

  bool esIgualA(T otra) => comparar(otra) == 0;

  bool esMayorOIgualQue(T otra) => comparar(otra) >= 0;

  bool esMenorOIgualQue(T otra) => comparar(otra) <= 0;

  bool esDistintoQue(T otra) => comparar(otra) != 0;
}

class FraccionComparable extends Fraccion
    with Comparable<Fraccion> {
  FraccionComparable(super.numerador, super.denominador);

  @override
  int comparar(Fraccion otra) {
    int resultado =
        numerador * otra.denominador -
        otra.numerador * denominador;

    return resultado.compareTo(0);
  }
}

void main() {
  FraccionComparable fraccion1 = FraccionComparable(2, 3);
  Fraccion fraccion2 = Fraccion(3, 4);

  print('Fracción 1: $fraccion1');
  print('Fracción 2: $fraccion2');

  print('\n--- COMPARACIONES ---');

  print('¿Es mayor?: ${fraccion1.esMayorQue(fraccion2)}');
  print('¿Es menor?: ${fraccion1.esMenorQue(fraccion2)}');
  print('¿Es igual?: ${fraccion1.esIgualA(fraccion2)}');
  print('¿Es mayor o igual?: ${fraccion1.esMayorOIgualQue(fraccion2)}');
  print('¿Es menor o igual?: ${fraccion1.esMenorOIgualQue(fraccion2)}');
  print('¿Es distinta?: ${fraccion1.esDistintoQue(fraccion2)}');
}
