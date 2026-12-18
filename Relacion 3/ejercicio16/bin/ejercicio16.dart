
import 'package:intl/intl.dart';

void main() {

  // Fecha actual
  DateTime ahora = DateTime.now();
  print('Fecha actual: $ahora');

  // Crear una fecha
  DateTime fecha = DateTime(2026, 12, 18, 20, 30);
  print('Fecha creada: $fecha');

  // Obtener datos de la fecha
  print('Año: ${fecha.year}');
  print('Mes: ${fecha.month}');
  print('Día: ${fecha.day}');
  print('Hora: ${fecha.hour}');
  print('Minutos: ${fecha.minute}');

  // Formatear fecha
  DateFormat formato = DateFormat('dd/MM/yyyy');
  print('Fecha formateada: ${formato.format(fecha)}');

  // Formato completo
  DateFormat formatoCompleto = DateFormat('dd/MM/yyyy HH:mm:ss');
  print('Fecha completa: ${formatoCompleto.format(fecha)}');

  // Añadir días
  DateTime nuevaFecha = fecha.add(Duration(days: 10));
  print('Dentro de 10 días: $nuevaFecha');

  // Restar días
  DateTime fechaAnterior = fecha.subtract(Duration(days: 5));
  print('Hace 5 días: $fechaAnterior');

  // Diferencia entre fechas
  Duration diferencia = nuevaFecha.difference(fecha);
  print('Diferencia: ${diferencia.inDays} días');

  // Comparar fechas
  print('¿Es posterior?: ${nuevaFecha.isAfter(fecha)}');
  print('¿Es anterior?: ${fechaAnterior.isBefore(fecha)}');

  // Fecha UTC
  print('Fecha UTC: ${ahora.toUtc()}');

  // Convertir texto en fecha
  DateTime fechaTexto = DateTime.parse('2026-12-25');
  print('Fecha desde texto: $fechaTexto');
}

