import 'validaciones.dart';

void main() {
  print(validarEmail("usuario@gmail.com"));
  print(validarEmail("nombre.apellido@hotmail.com"));
  print(validarEmail("correo@dominio.es"));
  print(validarEmail("usuario.com"));
  print(validarEmail("usuario@"));
}
