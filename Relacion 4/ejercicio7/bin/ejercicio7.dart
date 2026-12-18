
import 'dart:math';

// Clase abstracta Figura
abstract class Figura {

  // Métodos abstractos
  double get area;
  double get perimetro;

  // Método para mostrar los valores
  void printValores() {
    print('Área: ${area.toStringAsFixed(2)}');
    print('Perímetro: ${perimetro.toStringAsFixed(2)}');
  }
}


// Clase Cuadrado
class Cuadrado extends Figura {

  final double lado;

  Cuadrado(this.lado);

  @override
  double get area => lado * lado;

  @override
  double get perimetro => 4 * lado;
}


// Clase Circulo
class Circulo extends Figura {

  final double radio;

  Circulo(this.radio);

  @override
  double get area => pi * radio * radio;

  @override
  double get perimetro => 2 * pi * radio;
}


// Clase Triangulo
class Triangulo extends Figura {

  final double lado1;
  final double lado2;
  final double lado3;

  Triangulo(this.lado1, this.lado2, this.lado3);

  @override
  double get area {
    double semiperimetro = perimetro / 2;

    // Fórmula de Herón
    return sqrt(
      semiperimetro *
      (semiperimetro - lado1) *
      (semiperimetro - lado2) *
      (semiperimetro - lado3)
    );
  }

  @override
  double get perimetro => lado1 + lado2 + lado3;
}


// Programa principal
void main() {

  // Crear una lista de figuras
  List<Figura> figuras = [

    Cuadrado(5),

    Circulo(3),

    Triangulo(3, 4, 5),

  ];

  // Recorrer la lista y mostrar los valores
  for (Figura figura in figuras) {

    print('----------------------');

    print(figura.runtimeType);

    figura.printValores();

  }

}
