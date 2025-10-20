import 'dart:io';
import 'dart:math' as math;

abstract class Figura {
  double area();
  double perimetro();
}

abstract class IExtraCalculations {
  double add10();
}

class Circulo implements Figura, IExtraCalculations {
  double radio = 0;

  Circulo([this.radio = 0]);

  @override
  double area() => math.pi * radio * radio;

  @override
  double perimetro() => 2 * math.pi * radio;

  @override
  double add10() => radio + 10;
}

class DivideByZeroException implements Exception {}

void main() {
  var circ = Circulo();
  circ.radio = 20;

  final resultArea = circ.area();
  final resultPerim = circ.perimetro();

  print('El área es: $resultArea y el perímetro es: $resultPerim');
  print('El radio + 10 es: ${circ.add10()}');

  // Bucle Fibonacci
  int prev = 0, next = 1;
  for (int i = 0; i < 10; i++) {
    print(prev);
    final sum = prev + next;
    prev = next;
    next = sum;
  }

  // --- Excepciones División ---
  try {
    stdout.write('\nNúmero a dividir:\n');
    final nInput = stdin.readLineSync();
    if (nInput == null) throw FormatException('Entrada vacía');
    final n = double.parse(nInput);

    stdout.write('Divisor:\n');
    final dInput = stdin.readLineSync();
    if (dInput == null) throw FormatException('Entrada vacía');
    final divisor = double.parse(dInput);

    if (divisor == 0) throw DivideByZeroException();

    print('Resultado: ${n / divisor}');
  } on DivideByZeroException {
    print('No se puede dividir por cero!');
  } on FormatException {
    print('Entrada no válida.');
  } catch (e) {
    print('Error desconocido: $e');
  }
}