import 'dart:io';

void main() {
  print("Ingrese el primer número:");

  double? a = double.tryParse(stdin.readLineSync()!);
  print("Ingrese el segundo número:");
  double? b = double.tryParse(stdin.readLineSync()!);

  const indeterminado = "Indeterminado";
  if (a != null && b != null) {
    print(
      "suma: ${a + b}, resta: ${a - b}, multiplicación: ${a * b}, división: ${(b != 0) ? (a / b) : indeterminado}",
    );
  } else {
    print("Por favor, ingrese números válidos.");
  }
}
