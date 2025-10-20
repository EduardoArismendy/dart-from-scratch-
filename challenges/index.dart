import 'dart:io';
import 'dart:math';

void ejecutarChallenge(int eleccion) {
  switch (eleccion) {
    case 1:
      challenge1();
      break;
    case 2:
      challenge2();
      break;
    case 3:
      challenge3();
      break;
    case 4:
      challenge4();
      break;
    case 5:
      challenge5();
      break;
    case 6:
      challenge6();
      break;
    case 7:
      challenge7();
      break;
    case 8:
      challenge8();
      break;
    case 9:
      challenge9();
      break;
    case 10:
      challenge10();
      break;
    case 11:
      challenge11();
      break;
    case 12:
      challenge12();
      break;
    case 13:
      challenge13();
      break;
    case 14:
      challenge14();
      break;
    case 15:
      challenge15();
      break;
    case 16:
      challenge16();
      break;
  }
}

// ==========================================================
// 1. Positivo, negativo o cero
void challenge1() {
  stdout.write("Ingrese un número: ");
  var n = double.parse(stdin.readLineSync()!);
  if (n > 0)
    print("El número es positivo.");
  else if (n < 0)
    print("El número es negativo.");
  else
    print("El número es cero.");
}

// ==========================================================
// 2. Operaciones básicas entre dos números
void challenge2() {
  stdout.write("Ingrese el primer número: ");
  var a = double.parse(stdin.readLineSync()!);
  stdout.write("Ingrese el segundo número: ");
  var b = double.parse(stdin.readLineSync()!);
  print("Suma: ${a + b}");
  print("Resta: ${a - b}");
  print("Multiplicación: ${a * b}");
  print("División: ${b != 0 ? a / b : "No se puede dividir por cero"}");
}

// ==========================================================
// 3. Cuadrado de un número
void challenge3() {
  stdout.write("Ingrese un número: ");
  var n = double.parse(stdin.readLineSync()!);
  print("El cuadrado de $n es ${n * n}");
}

// ==========================================================
// 4. Área de un círculo
void challenge4() {
  stdout.write("Ingrese el radio del círculo: ");
  var r = double.parse(stdin.readLineSync()!);
  print("El área del círculo es ${pi * r * r}");
}

// ==========================================================
// 5. Día de la semana
void challenge5() {
  stdout.write("Ingrese un número del 1 al 7: ");
  int n = int.parse(stdin.readLineSync()!);
  const dias = [
    "Lunes",
    "Martes",
    "Miércoles",
    "Jueves",
    "Viernes",
    "Sábado",
    "Domingo",
  ];
  if (n >= 1 && n <= 7)
    print("Día: ${dias[n - 1]}");
  else
    print("Número inválido. Debe ser entre 1 y 7.");
}

// ==========================================================
// 6. Impuesto
void challenge6() {
  stdout.write("Ingrese su ingreso anual: ");
  var ingreso = double.parse(stdin.readLineSync()!);
  double impuesto;
  if (ingreso <= 10000)
    impuesto = ingreso * 0.05;
  else if (ingreso <= 20000)
    impuesto = ingreso * 0.1;
  else
    impuesto = ingreso * 0.15;
  print("El impuesto a pagar es: \$${impuesto.toStringAsFixed(2)}");
}

// ==========================================================
// 7. División (verifica división por cero)
void challenge7() {
  stdout.write("Ingrese el dividendo: ");
  var a = double.parse(stdin.readLineSync()!);
  stdout.write("Ingrese el divisor: ");
  var b = double.parse(stdin.readLineSync()!);
  if (b == 0)
    print("❌ Error: no se puede dividir entre cero.");
  else
    print("Resultado: ${a / b}");
}

// ==========================================================
// 8. Suma de impares entre 1 y 100
void challenge8() {
  int suma = 0;
  for (int i = 1; i <= 100; i += 2) {
    suma += i;
  }
  print("La suma de los números impares entre 1 y 100 es: $suma");
}

// ==========================================================
// 9. Suma de fracciones
void challenge9() {
  stdout.write("Ingrese numerador de la primera fracción: ");
  var n1 = double.parse(stdin.readLineSync()!);
  stdout.write("Ingrese denominador de la primera fracción: ");
  var d1 = double.parse(stdin.readLineSync()!);
  stdout.write("Ingrese numerador de la segunda fracción: ");
  var n2 = double.parse(stdin.readLineSync()!);
  stdout.write("Ingrese denominador de la segunda fracción: ");
  var d2 = double.parse(stdin.readLineSync()!);

  double numerador = (n1 * d2) + (n2 * d1);
  double denominador = d1 * d2;
  print("La suma de las fracciones es: $numerador / $denominador");
}

// ==========================================================
// 10. Palabra en orden inverso
void challenge10() {
  stdout.write("Ingrese una palabra: ");
  String palabra = stdin.readLineSync()!;
  String inversa = palabra.split('').reversed.join('');
  print("Palabra inversa: $inversa");
}

// ==========================================================
// 11. Promedio de tres números
void challenge11() {
  stdout.write("Ingrese tres números separados por espacio: ");
  var partes = stdin.readLineSync()!.split(' ');
  var nums = partes.map(double.parse).toList();
  double promedio = (nums[0] + nums[1] + nums[2]) / 3;
  print("El promedio es: $promedio");
}

// ==========================================================
// 12. Número más grande de cinco
void challenge12() {
  stdout.write("Ingrese cinco números separados por espacio: ");
  var partes = stdin.readLineSync()!.split(' ');
  var nums = partes.map(double.parse).toList();
  print("El número más grande es: ${nums.reduce(max)}");
}

// ==========================================================
// 13. Palíndromo
void challenge13() {
  stdout.write("Ingrese una palabra: ");
  String palabra = stdin.readLineSync()!.toLowerCase();
  String inversa = palabra.split('').reversed.join('');
  if (palabra == inversa)
    print("✅ Es un palíndromo.");
  else
    print("❌ No es un palíndromo.");
}

// ==========================================================
// 14. Par o impar
void challenge14() {
  stdout.write("Ingrese un número entero: ");
  int n = int.parse(stdin.readLineSync()!);
  print(n % 2 == 0 ? "Es par." : "Es impar.");
}

// ==========================================================
// 15. En rango de 0 a 10
void challenge15() {
  stdout.write("Ingrese un número: ");
  var n = double.parse(stdin.readLineSync()!);
  if (n >= 0 && n <= 10)
    print("Está en el rango de 0 a 10.");
  else
    print("Fuera del rango.");
}

// ==========================================================
// 16. Número aleatorio y comparación
void challenge16() {
  var random = Random();
  int secreto = random.nextInt(10) + 1;
  stdout.write("Adivine el número (1 a 10): ");
  int intento = int.parse(stdin.readLineSync()!);
  if (intento == secreto)
    print("🎯 ¡Correcto! Era $secreto.");
  else
    print("❌ Incorrecto. El número era $secreto.");
}
