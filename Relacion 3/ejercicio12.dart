import 'validaciones.dart';

void main() {
  String email = "alumno@gmail.com";

  if (validarEmail(email)) {
    print("Correo correcto");
  } else {
    print("Correo incorrecto");
  }
}