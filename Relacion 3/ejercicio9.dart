
import 'validaciones.dart';

void main() {
  print(validarURL("https://www.google.com"));
  print(validarURL("http://www.youtube.com"));
  print(validarURL("https://www.google.com/search"));
  print(validarURL("www.google.com"));
  print(validarURL("hola"));
}
