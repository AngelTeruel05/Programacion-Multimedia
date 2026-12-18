
import 'package:test/test.dart';
import 'package:ejercicio14/punto_vector.dart';

void main() {
  group('Tests de la clase Punto', () {
    test('Constructor y coordenadas', () {
      Punto punto = Punto(1, 2, 3);

      expect(punto.x, 1);
      expect(punto.y, 2);
      expect(punto.z, 3);
    });

    test('Trasladar en X', () {
      Punto punto = Punto(1, 2, 3);

      punto.trasladarX(5);

      expect(punto.x, 6);
    });

    test('Trasladar en Y', () {
      Punto punto = Punto(1, 2, 3);

      punto.trasladarY(4);

      expect(punto.y, 6);
    });

    test('Trasladar en Z', () {
      Punto punto = Punto(1, 2, 3);

      punto.trasladarZ(7);

      expect(punto.z, 10);
    });

    test('toString', () {
      Punto punto = Punto(1, 2, 3);

      expect(punto.toString(), '(1.0, 2.0, 3.0)');
    });
  });

  group('Tests de la clase Vector', () {
    test('Constructor', () {
      Vector vector = Vector(1, 2, 3);

      expect(vector.x, 1);
      expect(vector.y, 2);
      expect(vector.z, 3);
    });

    test('Trasladar vector', () {
      Vector vector = Vector(1, 2, 3);

      vector.trasladar(2, 3, 4);

      expect(vector.x, 3);
      expect(vector.y, 5);
      expect(vector.z, 7);
    });

    test('Multiplicar por un escalar', () {
      Vector vector = Vector(1, 2, 3);

      vector.escalar(2);

      expect(vector.x, 2);
      expect(vector.y, 4);
      expect(vector.z, 6);
    });

    test('Sumar dos vectores', () {
      Vector vector1 = Vector(1, 2, 3);
      Vector vector2 = Vector(4, 5, 6);

      Vector resultado = vector1.sumar(vector2);

      expect(resultado.x, 5);
      expect(resultado.y, 7);
      expect(resultado.z, 9);
    });

    test('Producto vectorial', () {
      Vector vector1 = Vector(1, 2, 3);
      Vector vector2 = Vector(4, 5, 6);

      Vector resultado = vector1.productoVectorial(vector2);

      expect(resultado.x, -3);
      expect(resultado.y, 6);
      expect(resultado.z, -3);
    });

    test('Producto escalar', () {
      Vector vector1 = Vector(1, 2, 3);
      Vector vector2 = Vector(4, 5, 6);

      double resultado = vector1.productoEscalar(vector2);

      expect(resultado, 32);
    });

    test('Módulo del vector', () {
      Vector vector = Vector(3, 4, 0);

      expect(vector.modulo(), 5);
    });

    test('toString', () {
      Vector vector = Vector(1, 2, 3);

      expect(vector.toString(), '(1.0, 2.0, 3.0)');
    });
  });
}
