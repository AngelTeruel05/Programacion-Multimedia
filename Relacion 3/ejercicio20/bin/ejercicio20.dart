
void main() {

  // 1. Función anónima asignada a una variable

  var saludar = () {
    print('Hola, esta es una función anónima');
  };

  saludar();


  // 2. Función anónima dentro de una función
  // de orden superior (forEach)

  List<String> nombres = [
    'Ana',
    'Carlos',
    'Maria',
    'Pedro'
  ];

  nombres.forEach((nombre) {
    print('Nombre: $nombre');
  });


  // 3. Función con sintaxis de flecha (=>)

  var sumar = (int a, int b) => a + b;

  print('Resultado de la suma: ${sumar(5, 3)}');


  // 4. Función como argumento de otra función

  void ejecutarFuncion(Function funcion) {
    funcion();
  }

  ejecutarFuncion(() {
    print('Esta función se ejecuta como argumento');
  });


  // 5. Función anónima dentro de map()

  List<int> numeros = [1, 2, 3, 4, 5];

  List<int> cuadrados = numeros.map((numero) {
    return numero * numero;
  }).toList();

  print('Numeros originales: $numeros');
  print('Numeros elevados al cuadrado: $cuadrados');

}
