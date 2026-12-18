import 'package:test/test.dart';
import 'package:ejercicio16/fraccion.dart';

void main() {
  group('Tests del constructor', () {
    test('Crea correctamente una fracción', () {
      final fraccion = Fraccion(2, 3);

      expect(fraccion.numerador, 2);
      expect(fraccion.denominador, 3);
    });

    test('No permite denominador cero', () {
      expect(
        () => Fraccion(2, 0),
        throwsArgumentError,
      );
    });

    test('Convierte denominador negativo', () {
      final fraccion = Fraccion(2, -3);

      expect(fraccion.numerador, -2);
      expect(fraccion.denominador, 3);
    });
  });

  group('Tests de operaciones matemáticas', () {
    final fraccion1 = Fraccion(1, 2);
    final fraccion2 = Fraccion(1, 3);

    test('Sumar dos fracciones', () {
      final resultado = fraccion1.sumar(fraccion2);

      expect(resultado.numerador, 5);
      expect(resultado.denominador, 6);
    });

    test('Restar dos fracciones', () {
      final resultado = fraccion1.restar(fraccion2);

      expect(resultado.numerador, 1);
      expect(resultado.denominador, 6);
    });

    test('Multiplicar dos fracciones', () {
      final resultado = fraccion1.multiplicar(fraccion2);

      expect(resultado.numerador, 1);
      expect(resultado.denominador, 6);
    });

    test('Dividir dos fracciones', () {
      final resultado = fraccion1.dividir(fraccion2);

      expect(resultado.numerador, 3);
      expect(resultado.denominador, 2);
    });

    test('No permite dividir entre una fracción cero', () {
      final cero = Fraccion(0, 5);

      expect(
        () => fraccion1.dividir(cero),
        throwsArgumentError,
      );
    });
  });

  group('Tests de simplificación', () {
    test('Simplifica correctamente una fracción', () {
      final fraccion = Fraccion(12, 18);
      final resultado = fraccion.simplificar();

      expect(resultado.numerador, 2);
      expect(resultado.denominador, 3);
    });

    test('Calcula correctamente el máximo común divisor', () {
      final fraccion = Fraccion(12, 18);

      expect(fraccion.maximoComunDivisor(12, 18), 6);
    });

    test('Simplifica una fracción negativa', () {
      final fraccion = Fraccion(-8, 12);
      final resultado = fraccion.simplificar();

      expect(resultado.numerador, -2);
      expect(resultado.denominador, 3);
    });
  });

  group('Tests de representación', () {
    test('toString muestra la fracción correctamente', () {
      final fraccion = Fraccion(3, 4);

      expect(fraccion.toString(), '3/4');
    });
  });
}
