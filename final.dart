import 'dart:io';
import 'menu/index.dart';
import 'challenges/index.dart';

void main(List<String> args) {
  print("____________----<>-----____________");
  stdout.write("Ingrese su nombre: ");
  String? nombre = stdin.readLineSync();

  print(
    "Hola, ${nombre ?? 'usuario'}! Por favor, elige un ejercicio del siguiente menú:",
  );
  print("------------------------------------");
  mostrarMenu();

  while (true) {
    stdout.write("\n👉 Ingrese una opción: ");
    String? entrada = stdin.readLineSync()?.toLowerCase();

    if (entrada == 'q' || entrada == 'exit') {
      break; // salir del bucle
    }

    int? eleccion = int.tryParse(entrada ?? '');
    if (eleccion != null && eleccion >= 1 && eleccion <= 16) {
      print("\nHas elegido el ejercicio $eleccion\n");
      ejecutarChallenge(eleccion);

      print("\nPresiona Enter para continuar...");
      stdin.readLineSync();
      stdout.write("\x1B[2J\x1B[0;0H"); // limpiar consola
      mostrarMenu();
    } else {
      print(
        "❌ Opción no válida. Ingrese un número entre 1 y 16 o 'q' / 'exit' para salir.",
      );
    }
  }

  print("\n👋 ¡Hasta luego!");
}
