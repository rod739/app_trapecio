import 'package:shared_preferences/shared_preferences.dart';
import '../domain/trapecio.dart';

class TrapecioPrefs {
  Future<void> guardar(Trapecio t) async {
    final p = await SharedPreferences.getInstance();
    await p.setDouble('B', t.baseMayor);
    await p.setDouble('b_menor', t.baseMenor);
    await p.setDouble('h', t.altura);
  }

  Future<Trapecio?> leer() async {
    final p = await SharedPreferences.getInstance();
    final B = p.getDouble('B');
    final b = p.getDouble('b_menor');
    final h = p.getDouble('h');
    if (B == null || b == null || h == null) return null;
    return Trapecio(B, b, h);
  }
}