import '../data/trapecio_prefs.dart';
import '../domain/trapecio.dart';

class TrapecioUseCase {
  final _prefs = TrapecioPrefs();

  Future<double> calcularArea(Trapecio t) async {
    await _prefs.guardar(t);
    return t.area();
  }

  Future<double> calcularPerimetro(Trapecio t) async {
    await _prefs.guardar(t);
    return t.perimetro();
  }

  Future<Trapecio?> ultimo() => _prefs.leer();
}