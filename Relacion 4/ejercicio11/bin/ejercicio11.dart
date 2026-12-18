
class Fraccion {
  int numerador;
  int denominador;

  Fraccion(this.numerador, this.denominador) {
    if (denominador == 0) {
      throw ArgumentError('El denominador no puede ser cero.');
    }

    // Evitamos que el denominador sea negativo.
    if (denominador < 0) {
      numerador = -numerador;
      denominador = -denominador;
    }
  }

  Fraccion sumar(Fraccion otra) {
    int nuevoNumerador =
        numerador * otra.denominador +
        otra.numerador * denominador;

    int nuevoDenominador = denominador * otra.denominador;

    return Fraccion(nuevoNumerador, nuevoDenominador).simplificar();
  }

  Fraccion restar(Fraccion otra) {
    int nuevoNumerador =
        numerador * otra.denominador -
        otra.numerador * denominador;

    int nuevoDenominador = denominador * otra.denominador;

    return Fraccion(nuevoNumerador, nuevoDenominador).simplificar();
  }

  Fraccion multiplicar(Fraccion otra) {
    int nuevoNumerador = numerador * otra.numerador;
    int nuevoDenominador = denominador * otra.denominador;

    return Fraccion(nuevoNumerador, nuevoDenominador).simplificar();
  }

  Fraccion dividir(Fraccion otra) {
    if (otra.numerador == 0) {
      throw ArgumentError('No se puede dividir entre una fracción igual a cero.');
    }

    int nuevoNumerador = numerador * otra.denominador;
    int nuevoDenominador = denominador * otra.numerador;

    return Fraccion(nuevoNumerador, nuevoDenominador).simplificar();
  }

  Fraccion simplificar() {
    int divisor = maximoComunDivisor(
      numerador.abs(),
      denominador.abs(),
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

void main() {
  Fraccion fraccion1 = Fraccion(2, 4);
  Fraccion fraccion2 = Fraccion(3, 6);

  print('Fracción 1: ${fraccion1.simplificar()}');
  print('Fracción 2: ${fraccion2.simplificar()}');

  print('\n--- OPERACIONES ---');

  print('Suma: ${fraccion1.sumar(fraccion2)}');
  print('Resta: ${fraccion1.restar(fraccion2)}');
  print('Multiplicación: ${fraccion1.multiplicar(fraccion2)}');
  print('División: ${fraccion1.dividir(fraccion2)}');

  print('\n--- SIMPLIFICACIÓN ---');

  Fraccion fraccion3 = Fraccion(12, 18);
  print('$fraccion3 simplificada: ${fraccion3.simplificar()}');
}
