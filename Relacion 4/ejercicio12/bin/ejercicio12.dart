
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

  Fraccion sumar(Fraccion otra) {
    return Fraccion(
      numerador * otra.denominador +
          otra.numerador * denominador,
      denominador * otra.denominador,
    ).simplificar();
  }

  Fraccion restar(Fraccion otra) {
    return Fraccion(
      numerador * otra.denominador -
          otra.numerador * denominador,
      denominador * otra.denominador,
    ).simplificar();
  }

  Fraccion multiplicar(Fraccion otra) {
    return Fraccion(
      numerador * otra.numerador,
      denominador * otra.denominador,
    ).simplificar();
  }

  Fraccion dividir(Fraccion otra) {
    if (otra.numerador == 0) {
      throw ArgumentError('No se puede dividir entre cero.');
    }

    return Fraccion(
      numerador * otra.denominador,
      denominador * otra.numerador,
    ).simplificar();
  }

  Fraccion simplificar() {
    int divisor = maximoComunDivisor(
      numerador.abs(),
      denominador,
    );

    return Fraccion(
      numerador ~/ divisor,
      denominador ~/ divisor,
    );
  }

  int maximoComunDivisor(int a, int b) {
    while (b != 0) {
      int resto = a % b;
      a = b;
      b = resto;
    }

    return a == 0 ? 1 : a;
  }

  @override
  String toString() {
    return '$numerador/$denominador';
  }
}

class FraccionComparable extends Fraccion {
  FraccionComparable(super.numerador, super.denominador);

  // Compara dos fracciones mediante productos cruzados.
  int comparar(Fraccion otra) {
    int resultado =
        numerador * otra.denominador -
        otra.numerador * denominador;

    return resultado.compareTo(0);
  }

  bool esMayorQue(Fraccion otra) {
    return comparar(otra) > 0;
  }

  bool esMenorQue(Fraccion otra) {
    return comparar(otra) < 0;
  }

  bool esIgualA(Fraccion otra) {
    return comparar(otra) == 0;
  }

  bool esMayorOIgualQue(Fraccion otra) {
    return comparar(otra) >= 0;
  }

  bool esMenorOIgualQue(Fraccion otra) {
    return comparar(otra) <= 0;
  }

  bool esDistintoQue(Fraccion otra) {
    return comparar(otra) != 0;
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
