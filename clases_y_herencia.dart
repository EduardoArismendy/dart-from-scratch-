void main() {
  var cuadr = Cuadrado();
  cuadr.Base = 20;
  cuadr.Altura = 40;

  print('El área es: ${cuadr.Area()}');
  print('El perímetro es: ${cuadr.Perimetro()}');
  print('El lado es: ${cuadr.Lado}');
}

class Rectangulo {
  double _base = 0;
  double _altura = 0;

  double get Base => _base;
  set Base(double value) => _base = value;

  double get Altura => _altura;
  set Altura(double value) => _altura = value;

  double Area() => _base * _altura;
  double Perimetro() => 2 * _base + 2 * _altura;
}

class Cuadrado extends Rectangulo {
  double get Lado => Base;
  set Lado(double value) {
    Base = value;
    Altura = value;
  }
}
