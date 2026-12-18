
import 'package:collection/collection.dart';

class BanderaFranjas {

  // Atributos
  String orientacion;
  List<String> colores;
  String? nombre;

  // Constructor
  BanderaFranjas({
    required this.orientacion,
    required this.colores,
    this.nombre,
  });

  // Mostrar la bandera
  void mostrarBandera() {
    print('Bandera: ${nombre ?? "Sin nombre"}');
    print('Orientación: $orientacion');
    print('Colores:');

    for (String color in colores) {
      print('- $color');
    }
  }

  // Convertir la bandera en un mapa
  Map<String, dynamic> toMap() {
    return {
      'orientacion': orientacion,
      'colores': colores,
      'nombre': nombre,
    };
  }

  // Comparar si dos banderas son idénticas
  bool esIdentica(BanderaFranjas otra) {
    return const DeepCollectionEquality()
        .equals(toMap(), otra.toMap());
  }

  // Comprobar si tienen los mismos colores
  // pero diferente orientación
  bool mismaBanderaOtraOrientacion(BanderaFranjas otra) {

    bool mismosColores = const ListEquality<String>()
        .equals(colores, otra.colores);

    bool diferenteOrientacion =
        orientacion != otra.orientacion;

    return mismosColores && diferenteOrientacion;
  }

  // Invertir el orden de los colores
  void invertirColores() {
    colores = colores.reversed.toList();
  }

  // Invertir la orientación
  void invertirOrientacion() {
    if (orientacion == 'horizontal') {
      orientacion = 'vertical';
    } else {
      orientacion = 'horizontal';
    }
  }
}

void main() {

  // Crear dos banderas
  BanderaFranjas bandera1 = BanderaFranjas(
    orientacion: 'horizontal',
    colores: ['Rojo', 'Amarillo', 'Rojo'],
    nombre: 'España',
  );

  BanderaFranjas bandera2 = BanderaFranjas(
    orientacion: 'horizontal',
    colores: ['Rojo', 'Amarillo', 'Rojo'],
    nombre: 'España',
  );

  // Crear otra bandera con distinta orientación
  BanderaFranjas bandera3 = BanderaFranjas(
    orientacion: 'vertical',
    colores: ['Rojo', 'Amarillo', 'Rojo'],
    nombre: 'Bandera de prueba',
  );

  // Mostrar bandera
  print('--- BANDERA 1 ---');
  bandera1.mostrarBandera();

  // Comparar banderas
  print('\n¿Son idénticas?');
  print(bandera1.esIdentica(bandera2));

  // Comparar diferente orientación
  print('\n¿Tienen los mismos colores y diferente orientación?');
  print(bandera1.mismaBanderaOtraOrientacion(bandera3));

  // Invertir colores
  print('\n--- INVERTIR COLORES ---');
  bandera1.invertirColores();
  bandera1.mostrarBandera();

  // Invertir orientación
  print('\n--- INVERTIR ORIENTACIÓN ---');
  bandera1.invertirOrientacion();
  bandera1.mostrarBandera();

}
