import 'dart:math';

class Trapecio {
  final double baseMayor, baseMenor, altura;
  Trapecio(this.baseMayor, this.baseMenor, this.altura);

  double area() => (baseMayor + baseMenor) * altura / 2;

  double perimetro() {
    final lado = sqrt(pow(altura, 2) + pow((baseMayor - baseMenor) / 2, 2));
    return baseMayor + baseMenor + 2 * lado;
  }

  @override
  String toString() => 'Trapecio B=$baseMayor, b=$baseMenor, h=$altura';
}