
import 'common.dart';

void main() {
  int n = inputInt("Introduce un número: ");

  int suma = 0;

  for (int i = 1; i <= n; i++) {
    suma += i;
  }

  print("La suma de los $n primeros números naturales es: $suma");
}
