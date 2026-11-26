void main() {

  // Declaramos una URI
  String direccion =
      "https://www.ejemplo.com:8080/ruta/pagina?nombre=Juan&edad=20#inicio";

  // Decodificar la URI
  String direccionDecodificada = Uri.decodeFull(direccion);

  print("URI decodificada:");
  print(direccionDecodificada);

  // Parsear la URI
  Uri uri = Uri.parse(direccionDecodificada);

  print("\nPARTES DE LA URI");

  print("Scheme: ${uri.scheme}");
  print("Host: ${uri.host}");
  print("Puerto: ${uri.port}");
  print("Path: ${uri.path}");
  print("Fragment: ${uri.fragment}");
  print("Origin: ${uri.origin}");
  print("Query: ${uri.query}");
  print("Query Parameters: ${uri.queryParameters}");

  // Acceder a los parámetros individualmente
  print("\nPARAMETROS");

  print("Nombre: ${uri.queryParameters['nombre']}");
  print("Edad: ${uri.queryParameters['edad']}");

  // Crear una URI nueva mediante el constructor
  Uri nuevaUri = Uri(
    scheme: "https",
    host: "www.google.com",
    path: "/buscar",
    queryParameters: {
      "nombre": "Dart",
      "tipo": "programacion"
    },
    fragment: "resultados"
  );

  print("\nURI CREADA:");

  print(nuevaUri);
}
