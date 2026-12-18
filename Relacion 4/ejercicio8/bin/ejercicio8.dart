
class CuentaBancaria {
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

  bool extraer(double cantidad) {
    if (cantidad <= 0 || cantidad > saldo) {
      return false;
    }

    saldo -= cantidad;
    numeroOperaciones++;
    return true;
  }

  bool transferir(CuentaBancaria destino, double cantidad) {
    if (identical(this, destino) ||
        cantidad <= 0 ||
        cantidad > saldo) {
      return false;
    }

    saldo -= cantidad;
    destino.saldo += cantidad;

    numeroOperaciones++;
    destino.numeroOperaciones++;

    return true;
  }

  @override
  String toString() {
    return 'Cuenta: $numeroCuenta\n'
        'Titular: $titular\n'
        'Saldo: ${saldo.toStringAsFixed(2)} €\n'
        'Número de operaciones: $numeroOperaciones';
  }
}

void main() {
  CuentaBancaria cuenta1 = CuentaBancaria(
    numeroCuenta: 'ES001',
    titular: 'Ana',
  );

  CuentaBancaria cuenta2 = CuentaBancaria(
    numeroCuenta: 'ES002',
    titular: 'Carlos',
  );

  print('--- Operaciones bancarias ---');

  cuenta1.depositar(500);
  cuenta1.depositar(200);

  cuenta1.extraer(100);

  cuenta1.transferir(cuenta2, 150);

  print('\n--- Cuenta 1 ---');
  print(cuenta1);

  print('\n--- Cuenta 2 ---');
  print(cuenta2);
}
