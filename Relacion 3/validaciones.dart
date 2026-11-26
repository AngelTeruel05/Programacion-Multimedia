bool validarColorRGB(String color) {
  RegExp patron = RegExp(
    r'^#([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6})$'
  );

  return patron.hasMatch(color);
}


bool validarURL(String url) {
  RegExp patron = RegExp(
    r'^https?://[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+(:[0-9]+)?(/[^\s]*)?$'
  );

  return patron.hasMatch(url);
}


bool validarEmail(String email) {
  RegExp patron = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
  );

  return patron.hasMatch(email);
}


bool validarDNI(String dni) {
  dni = dni.toUpperCase().trim();

  // Comprobar el formato
  RegExp patron = RegExp(r'^[0-9]{8}[A-Z]$');

  if (!patron.hasMatch(dni)) {
    return false;
  }

  // Obtener el número
  int numero = int.parse(dni.substring(0, 8));

  // Letras correspondientes al resto
  String letras = "TRWAGMYFPDXBNJZSQVHLCKE";

  // Calcular la letra correcta
  String letraCorrecta = letras[numero % 23];

  return dni[8] == letraCorrecta;
}


/**
 * Libreria de validaciones
 */

// Validar colores RGB
bool validarColorRGB(String color) {
  RegExp patron = RegExp(
    r'^#([0-9A-Fa-f]{3}|[0-9A-Fa-f]{6})$'
  );

  return patron.hasMatch(color);
}

// Validar URL
bool validarURL(String url) {
  RegExp patron = RegExp(
    r'^https?://[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+(:[0-9]+)?(/[^\s]*)?$'
  );

  return patron.hasMatch(url);
}

// Validar correo electronico
bool validarEmail(String email) {
  RegExp patron = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
  );

  return patron.hasMatch(email);
}

// Validar DNI español
bool validarDNI(String dni) {
  dni = dni.toUpperCase().trim();

  RegExp patron = RegExp(r'^[0-9]{8}[A-Z]$');

  if (!patron.hasMatch(dni)) {
    return false;
  }

  int numero = int.parse(dni.substring(0, 8));

  String letras = "TRWAGMYFPDXBNJZSQVHLCKE";

  String letraCorrecta = letras[numero % 23];

  return dni[8] == letraCorrecta;
}
