import 'dart:math';

class Punto {
  double x;
  double y;
  double z;

  // Constructor
  Punto(this.x, this.y, this.z);

  // Trasladar en X
  void trasladarX(double valor) {
    x += valor;
  }

  // Trasladar en Y
  void trasladarY(double valor) {
    y += valor;
  }

  // Trasladar en Z
  void trasladarZ(double valor) {
    z += valor;
  }

  @override
  String toString() {
    return '($x, $y, $z)';
  }
}

class Vector {
  // Origen y destino utilizando la clase Punto
  Punto origen;
  Punto destino;

  // Constructor
  Vector(this.origen, this.destino);

  // Componentes del vector
  double get dx => destino.x - origen.x;
  double get dy => destino.y - origen.y;
  double get dz => destino.z - origen.z;

  // Producto escalar
  double productoEscalar(Vector otroVector) {
    return dx * otroVector.dx +
        dy * otroVector.dy +
        dz * otroVector.dz;
  }

  // Multiplicar por un escalar
  Vector multiplicarPorEscalar(double escalar) {
    return Vector(
      Punto(origen.x, origen.y, origen.z),
      Punto(
        origen.x + dx * escalar,
        origen.y + dy * escalar,
        origen.z + dz * escalar,
      ),
    );
  }

  // Sumar dos vectores
  Vector suma(Vector otroVector) {
    return Vector(
      Punto(origen.x, origen.y, origen.z),
      Punto(
        origen.x + dx + otroVector.dx,
        origen.y + dy + otroVector.dy,
        origen.z + dz + otroVector.dz,
      ),
    );
  }

  // Calcular el módulo
  double modulo() {
    return sqrt(dx * dx + dy * dy + dz * dz);
  }

  @override
  String toString() {
    return 'Vector(origen: $origen, destino: $destino)';
  }
}

void main() {
  // Crear dos vectores
  Vector vector1 = Vector(
    Punto(0, 0, 0),
    Punto(3, 4, 0),
  );

  Vector vector2 = Vector(
    Punto(0, 0, 0),
    Punto(1, 2, 3),
  );

  // Mostrar vectores
  print('VECTOR 1');
  print(vector1);

  print('\nVECTOR 2');
  print(vector2);

  // Producto escalar
  print('\nProducto escalar:');
  print(vector1.productoEscalar(vector2));

  // Multiplicar por escalar
  print('\nVector multiplicado por 2:');
  print(vector1.multiplicarPorEscalar(2));

  // Sumar vectores
  print('\nSuma de vectores:');
  print(vector1.suma(vector2));

  // Calcular módulo
  print('\nMódulo del vector 1:');
  print(vector1.modulo());
}
