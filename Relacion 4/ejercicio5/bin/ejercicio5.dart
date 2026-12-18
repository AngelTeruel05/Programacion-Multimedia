
class Punto {

  double x;
  double y;
  double z;

  // Constructor
  Punto(this.x, this.y, this.z);

  // Trasladar coordenadas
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
  String toString() {
    return '($x, $y, $z)';
  }
}


class Vector {

  // Atributos
  Punto inicio;
  Punto fin;

  // Constructor
  Vector(this.inicio, this.fin);

  // Calcular componentes del vector
  double get dx => fin.x - inicio.x;
  double get dy => fin.y - inicio.y;
  double get dz => fin.z - inicio.z;

  // Trasladar horizontalmente
  void trasladarX(double valor) {
    inicio.trasladarX(valor);
    fin.trasladarX(valor);
  }

  // Trasladar verticalmente
  void trasladarY(double valor) {
    inicio.trasladarY(valor);
    fin.trasladarY(valor);
  }

  // Trasladar en la cota
  void trasladarZ(double valor) {
    inicio.trasladarZ(valor);
    fin.trasladarZ(valor);
  }

  // Multiplicar vector por un escalar
  Vector multiplicarPorEscalar(double escalar) {
    return Vector(
      Punto(inicio.x, inicio.y, inicio.z),
      Punto(
        inicio.x + dx * escalar,
        inicio.y + dy * escalar,
        inicio.z + dz * escalar,
      ),
    );
  }

  // Sumar dos vectores
  Vector sumar(Vector otro) {
    return Vector(
      Punto(inicio.x, inicio.y, inicio.z),
      Punto(
        inicio.x + dx + otro.dx,
        inicio.y + dy + otro.dy,
        inicio.z + dz + otro.dz,
      ),
    );
  }

  // Producto vectorial
  Vector productoVectorial(Vector otro) {
    double x = dy * otro.dz - dz * otro.dy;
    double y = dz * otro.dx - dx * otro.dz;
    double z = dx * otro.dy - dy * otro.dx;

    return Vector(
      Punto(0, 0, 0),
      Punto(x, y, z),
    );
  }

  @override
  String toString() {
    return 'Vector(inicio: $inicio, fin: $fin)';
  }
}


void main() {

  // Crear dos vectores
  Vector vector1 = Vector(
    Punto(0, 0, 0),
    Punto(2, 3, 4),
  );

  Vector vector2 = Vector(
    Punto(0, 0, 0),
    Punto(1, 2, 3),
  );

  print('VECTOR 1');
  print(vector1);

  print('\nVECTOR 2');
  print(vector2);

  // Trasladar vector
  vector1.trasladarX(2);
  vector1.trasladarY(1);
  vector1.trasladarZ(3);

  print('\nVECTOR 1 TRASLADADO');
  print(vector1);

  // Multiplicar por un escalar
  Vector multiplicado = vector1.multiplicarPorEscalar(2);

  print('\nVECTOR MULTIPLICADO POR 2');
  print(multiplicado);

  // Sumar vectores
  Vector suma = vector1.sumar(vector2);

  print('\nSUMA DE VECTORES');
  print(suma);

  // Producto vectorial
  Vector producto = vector1.productoVectorial(vector2);

  print('\nPRODUCTO VECTORIAL');
  print(producto);

}
