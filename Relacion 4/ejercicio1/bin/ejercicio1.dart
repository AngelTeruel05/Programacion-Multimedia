
class Persona {

  // Atributos
  String nombre;
  int edad;
  double altura;

  // Constructor
  Persona(this.nombre, this.edad, this.altura);

  // Método para mostrar la descripción
  String personaDescripcion() {
    return 'Mi nombre es $nombre. Tengo $edad años, '
        'tengo $altura metros de altura.';
  }

  // Sobrescribir el método toString()
  @override
  String toString() {
    return 'Persona(nombre: $nombre, edad: $edad, altura: $altura)';
  }
}

void main() {

  // Crear dos instancias de Persona
  Persona persona1 = Persona('Andrea', 36, 1.84);
  Persona persona2 = Persona('Carlos', 25, 1.75);

  // Llamar al método personaDescripcion()
  print(persona1.personaDescripcion());
  print(persona2.personaDescripcion());

  // Llamar al método toString()
  print(persona1.toString());
  print(persona2.toString());

}
