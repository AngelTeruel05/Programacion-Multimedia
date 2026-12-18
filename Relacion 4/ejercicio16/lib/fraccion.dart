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
