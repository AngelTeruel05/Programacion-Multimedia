
import 'package:test/test.dart';
import '../lib/validaciones.dart';

void main() {

  // EJERCICIO 8: COLORES
  group('Validación de colores', () {

    test('Colores correctos', () {
      expect(validarColor('#FFFFFF'), true);
      expect(validarColor('#000000'), true);
      expect(validarColor('#FF0000'), true);
      expect(validarColor('#abcdef'), true);
    });

    test('Colores incorrectos', () {
      expect(validarColor('FFFFFF'), false);
      expect(validarColor('#FFF'), false);
      expect(validarColor('#12345678'), false);
      expect(validarColor('#GGGGGG'), false);
      expect(validarColor(''), false);
    });

  });


  // EJERCICIO 9: NÚMEROS POSITIVOS
  group('Validación de números positivos', () {

    test('Números positivos', () {
      expect(esPositivo(5), true);
      expect(esPositivo(10), true);
    });

    test('Números negativos y cero', () {
      expect(esPositivo(-5), false);
      expect(esPositivo(0), false);
    });

  });


  // EJERCICIO 10: NÚMEROS PARES
  group('Validación de números pares', () {

    test('Números pares', () {
      expect(esPar(2), true);
      expect(esPar(4), true);
      expect(esPar(0), true);
    });

    test('Números impares', () {
      expect(esPar(3), false);
      expect(esPar(7), false);
    });

  });


  // EJERCICIO 11: CORREOS ELECTRÓNICOS
  group('Validación de correos electrónicos', () {

    test('Correos válidos', () {
      expect(esCorreoValido('usuario@gmail.com'), true);
      expect(esCorreoValido('nombre@hotmail.es'), true);
    });

    test('Correos incorrectos', () {
      expect(esCorreoValido('usuario'), false);
      expect(esCorreoValido('usuario@'), false);
      expect(esCorreoValido('@gmail.com'), false);
    });

  });


  // EJERCICIO 12: CONTRASEÑAS
  group('Validación de contraseñas', () {

    test('Contraseñas válidas', () {
      expect(validarContrasena('12345678'), true);
      expect(validarContrasena('contraseña123'), true);
    });

    test('Contraseñas demasiado cortas', () {
      expect(validarContrasena('1234567'), false);
      expect(validarContrasena('abc'), false);
      expect(validarContrasena(''), false);
    });

  });

}
