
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
    if (identical(this, destino)) {
      return false;
    }

    if (!extraer(cantidad)) {
      return false;
    }

    if (!destino.depositar(cantidad)) {
      depositar(cantidad);
      return false;
    }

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
  }) {
    if (limiteCredito < 0) {
      throw ArgumentError('El límite de crédito no puede ser negativo.');
    }
  }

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
