
abstract class CuentaBancaria {
  final String numeroCuenta;
  final String titular;
  double saldo;
  int numeroOperaciones;

  CuentaBancaria({
    required this.numeroCuenta,
    required this.titular,
  })  : saldo = 0.0,
        numeroOperaciones = 0;

  bool depositar(double cantidad) {
    if (cantidad <= 0) {
      return false;
    }

    saldo += cantidad;
    numeroOperaciones++;
    return true;
  }

  bool extraer(double cantidad);

  bool transferir(CuentaBancaria destino, double cantidad) {
    if (identical(this, destino) || !extraer(cantidad)) {
      return false;
    }

    destino.depositar(cantidad);
    return true;
  }

  @override
  String toString() {
    return 'Cuenta: $numeroCuenta\n'
        'Titular: $titular\n'
        'Saldo: ${saldo.toStringAsFixed(2)} €\n'
        'Operaciones: $numeroOperaciones';
  }
}

class CuentaDebito extends CuentaBancaria {
  CuentaDebito({
    required super.numeroCuenta,
    required super.titular,
  });

  @override
  bool extraer(double cantidad) {
    if (cantidad <= 0 || cantidad > saldo) {
      return false;
    }

    saldo -= cantidad;
    numeroOperaciones++;
    return true;
  }
}

class CuentaCredito extends CuentaBancaria {
  final double limiteCredito;

  CuentaCredito({
    required super.numeroCuenta,
    required super.titular,
    required this.limiteCredito,
  });

  @override
  bool extraer(double cantidad) {
    if (cantidad <= 0 || saldo - cantidad < -limiteCredito) {
      return false;
    }

    saldo -= cantidad;
    numeroOperaciones++;
    return true;
  }
}

void main() {
  CuentaDebito cuentaDebito = CuentaDebito(
    numeroCuenta: 'ES001',
    titular: 'Ana',
  );

  CuentaCredito cuentaCredito = CuentaCredito(
    numeroCuenta: 'ES002',
    titular: 'Carlos',
    limiteCredito: 500,
  );

  print('--- CUENTA DE DÉBITO ---');

  cuentaDebito.depositar(300);
  cuentaDebito.extraer(100);
  cuentaDebito.extraer(250); // No se permite.

  print(cuentaDebito);

  print('\n--- CUENTA DE CRÉDITO ---');

  cuentaCredito.depositar(100);
  cuentaCredito.extraer(400); // Saldo: -300.
  cuentaCredito.extraer(300); // No se permite: supera el límite.

  print(cuentaCredito);
}
