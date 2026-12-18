
library validaciones;

// Ejercicio 8: validar colores
bool validarColor(String color) {
  return RegExp(r'^#[0-9A-Fa-f]{6}$').hasMatch(color);
}

// Ejercicio 9: números positivos
bool esPositivo(int numero) {
  return numero > 0;
}

// Ejercicio 10: números pares
bool esPar(int numero) {
  return numero % 2 == 0;
}

// Ejercicio 11: correos electrónicos
bool esCorreoValido(String correo) {
  return RegExp(
    r'^[^@\s]+@[^@\s]+\.[^@\s]+$'
  ).hasMatch(correo);
}

// Ejercicio 12: contraseñas
bool validarContrasena(String contrasena) {
  return contrasena.length >= 8;
}
