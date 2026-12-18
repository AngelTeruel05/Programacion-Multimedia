
class Punto {

  // Atributos
  double x;
  double y;
  double z;

  // Constructor
  Punto(this.x, this.y, this.z);

  // Trasladar en horizontal (X)
  void trasladarX(double valor) {
    x += valor;
  }

  // Trasladar en vertical (Y)
  void trasladarY(double valor) {
    y += valor;
  }

  // Trasladar en la cota (Z)
  void trasladarZ(double valor) {
    z += valor;
  }

  // Mostrar las coordenadas
  @override
  String toString() {
    return '($x, $y, $z)';
  }
}

void main() {

  // Crear un punto
  Punto punto1 = Punto(2, 3, 4);

  print('Punto inicial: $punto1');

  // Trasladar en X
  punto1.trasladarX(5);
  print('Después de trasladar en X: $punto1');

  // Trasladar en Y
  punto1.trasladarY(3);
  print('Después de trasladar en Y: $punto1');

  // Trasladar en Z
  punto1.trasladarZ(2);
  print('Después de trasladar en Z: $punto1');

}
