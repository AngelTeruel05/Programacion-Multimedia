
import 'package:test/test.dart';
import 'package:ejercicio15/cuentas_bancarias.dart';

void main() {
  group('Tests de CuentaDebito', () {
    late CuentaDebito cuenta;

    setUp(() {
      cuenta = CuentaDebito(
        numeroCuenta: 'ES001',
        titular: 'Ana',
      );
    });

    test('La cuenta empieza con saldo cero', () {
      expect(cuenta.saldo, 0);
      expect(cuenta.numeroOperaciones, 0);
    });

    test('Permite ingresar dinero', () {
      expect(cuenta.depositar(200), isTrue);
      expect(cuenta.saldo, 200);
      expect(cuenta.numeroOperaciones, 1);
    });

    test('No permite ingresar cantidades negativas o cero', () {
      expect(cuenta.depositar(-50), isFalse);
      expect(cuenta.depositar(0), isFalse);
      expect(cuenta.saldo, 0);
    });

    test('Permite retirar dinero si hay saldo suficiente', () {
      cuenta.depositar(200);

      expect(cuenta.extraer(50), isTrue);
      expect(cuenta.saldo, 150);
    });

    test('No permite retirar más dinero del disponible', () {
      cuenta.depositar(100);

      expect(cuenta.extraer(150), isFalse);
      expect(cuenta.saldo, 100);
    });

    test('No permite retirar cantidades negativas o cero', () {
      cuenta.depositar(100);

      expect(cuenta.extraer(-10), isFalse);
      expect(cuenta.extraer(0), isFalse);
      expect(cuenta.saldo, 100);
    });

    test('Permite transferir dinero a otra cuenta', () {
      cuenta.depositar(200);

      final destino = CuentaDebito(
        numeroCuenta: 'ES002',
        titular: 'Carlos',
      );

      expect(cuenta.transferir(destino, 50), isTrue);
      expect(cuenta.saldo, 150);
      expect(destino.saldo, 50);
    });

    test('No permite transferir dinero a sí misma', () {
      cuenta.depositar(100);

      expect(cuenta.transferir(cuenta, 50), isFalse);
      expect(cuenta.saldo, 100);
    });
  });

  group('Tests de CuentaCredito', () {
    late CuentaCredito cuenta;

    setUp(() {
      cuenta = CuentaCredito(
        numeroCuenta: 'ES003',
        titular: 'Luis',
        limiteCredito: 500,
      );
    });

    test('Permite retirar aunque el saldo sea cero', () {
      expect(cuenta.extraer(200), isTrue);
      expect(cuenta.saldo, -200);
    });

    test('Permite llegar exactamente al límite de crédito', () {
      expect(cuenta.extraer(500), isTrue);
      expect(cuenta.saldo, -500);
    });

    test('No permite superar el límite de crédito', () {
      expect(cuenta.extraer(501), isFalse);
      expect(cuenta.saldo, 0);
    });

    test('Permite ingresar dinero para reducir la deuda', () {
      cuenta.extraer(300);

      expect(cuenta.depositar(100), isTrue);
      expect(cuenta.saldo, -200);
    });

    test('No permite cantidades negativas o cero', () {
      expect(cuenta.extraer(-10), isFalse);
      expect(cuenta.extraer(0), isFalse);
      expect(cuenta.saldo, 0);
    });

    test('No permite crear un límite de crédito negativo', () {
      expect(
        () => CuentaCredito(
          numeroCuenta: 'ES004',
          titular: 'Pedro',
          limiteCredito: -100,
        ),
        throwsArgumentError,
      );
    });
  });

  group('Tests de representación', () {
    test('toString muestra los datos de la cuenta', () {
      final cuenta = CuentaDebito(
        numeroCuenta: 'ES005',
        titular: 'Marta',
      );

      cuenta.depositar(100);

      expect(cuenta.toString(), contains('ES005'));
      expect(cuenta.toString(), contains('Marta'));
      expect(cuenta.toString(), contains('100.00 €'));
    });
  });
}
