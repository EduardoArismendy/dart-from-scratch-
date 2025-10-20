import 'dart:io';

void main() {
  print('Hello, Dart!');
  print('Escribe un nombre: ');
  String? nombre = stdin.readLineSync();
  print('Hola, $nombre!');
  print('Escribe fecha de nacimiento (DD/MM/YYYY): ');
  String? fechaNacimiento = stdin.readLineSync();
  DateTime? dateConverted = _convertToDateTime(fechaNacimiento);
  if (dateConverted == null) {
    print('Fecha de nacimiento no válida.');
    return;
  }
  print('Tu fecha de nacimiento es: $fechaNacimiento');

  var persona = Person(nombre ?? 'Desconocido', dateConverted);

  print('Nombre: ${persona.name}, Edad: ${persona.age}');
}

class Person {
  final String name;
  final DateTime birthDate;
  final int? age;
  Person(this.name, this.birthDate)
    : age = DateTime.now().year - birthDate.year;
}

DateTime? _convertToDateTime(String? date) {
  if (date == null) return null;
  List<String> parts = date.split('/');
  if (parts.length != 3) return null;
  return DateTime.tryParse('${parts[2]}-${parts[1]}-${parts[0]}');
}
