
import 'dart:math';

class Punto {
  double x;
  double y;
  double z;

  Punto(this.x, this.y, this.z);

  void trasladarX(double valor) {
    x += valor;
  }

  void trasladarY(double valor) {
    y += valor;
  }

  void trasladarZ(double valor) {
    z += valor;
  }

  @override
  String toString() => '($x, $y, $z)';
}

class Vector {
  double x;
  double y;
  double z;

  Vector(this.x, this.y, this.z);

  void trasladar(double dx, double dy, double dz) {
    x += dx;
    y += dy;
    z += dz;
  }

  void escalar(double factor) {
    x *= factor;
    y *= factor;
    z *= factor;
  }

  Vector sumar(Vector otro) {
    return Vector(
      x + otro.x,
      y + otro.y,
      z + otro.z,
    );
  }

  Vector productoVectorial(Vector otro) {
    return Vector(
      y * otro.z - z * otro.y,
      z * otro.x - x * otro.z,
      x * otro.y - y * otro.x,
    );
  }

  double productoEscalar(Vector otro) {
    return x * otro.x + y * otro.y + z * otro.z;
  }

  double modulo() {
    return sqrt(x * x + y * y + z * z);
  }

  @override
  String toString() => '($x, $y, $z)';
}
