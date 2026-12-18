
class CuentaBancaria {
  final String numeroCuenta;
  final String titular;
  final bool permiteCredito;
  final double limiteCredito;

  double saldo;
  int numeroOperaciones;

  CuentaBancaria({
    required this.numeroCuenta,
    required this.titular,
    this.permiteCredito = false,
    this.limiteCredito = 0,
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

  bool extraer(double cantidad) {
    if (cantidad <= 0) {
      return false;
    }

    if (!permiteCredito && cantidad > saldo) {
      return false;
    }

    if (permiteCredito && saldo - cantidad < -limiteCredito) {
      return false;
    }

    saldo -= cantidad;
    numeroOperaciones++;
    return true;
  }

  bool transferir(CuentaBancaria destino, double cantidad) {
    if (identical(this, destino) || !extraer(cantidad)) {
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

void main() {
  CuentaBancaria cuentaDebito = CuentaBancaria(
    numeroCuenta: 'ES001',
    titular: 'Ana',
  );

  CuentaBancaria cuentaCredito = CuentaBancaria(
    numeroCuenta: 'ES002',
    titular: 'Carlos',
    permiteCredito: true,
    limiteCredito: 500,
  );

  print('--- CUENTA DE DÉBITO ---');

  cuentaDebito.depositar(300);
  cuentaDebito.extraer(100);
  cuentaDebito.extraer(250); // No se permite.

  print(cuentaDebito);

  print('\n--- CUENTA DE CRÉDITO ---');

  cuentaCredito.depositar(100);
  cuentaCredito.extraer(400);
  cuentaCredito.extraer(300); // No se permite.

  print(cuentaCredito);
}
