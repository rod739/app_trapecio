import 'package:flutter/material.dart';
import '../../domain/trapecio.dart';
import '../../usecase/trapecio_usecase.dart';
import '../widgets/trapecio_painter.dart';

class AreaTrapecioScreen extends StatefulWidget {
  const AreaTrapecioScreen({super.key});
  @override
  State<AreaTrapecioScreen> createState() => _AreaTrapecioScreenState();
}

class _AreaTrapecioScreenState extends State<AreaTrapecioScreen> {
  final _mayor = TextEditingController();
  final _menor = TextEditingController();
  final _altura = TextEditingController();
  final _useCase = TrapecioUseCase();
  String _resultado = '';

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final t = await _useCase.ultimo();
    if (t == null || !mounted) return;
    _mayor.text = '${t.baseMayor}';
    _menor.text = '${t.baseMenor}';
    _altura.text = '${t.altura}';
  }

  Future<void> _calcular(bool esArea) async {
    final B = double.tryParse(_mayor.text);
    final b = double.tryParse(_menor.text);
    final h = double.tryParse(_altura.text);
    if (B == null || b == null || h == null || B <= 0 || b <= 0 || h <= 0) {
      setState(() => _resultado = 'Escribe números mayores a 0');
      return;
    }
    final t = Trapecio(B, b, h);
    final r = esArea
        ? await _useCase.calcularArea(t)
        : await _useCase.calcularPerimetro(t);
    if (!mounted) return;
    setState(() => _resultado =
        '${esArea ? "Área" : "Perímetro"}: ${r.toStringAsFixed(2)}');
  }

  Widget _campo(String texto, TextEditingController c) => TextField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(labelText: texto),
      );

  @override
  void dispose() {
    _mayor.dispose();
    _menor.dispose();
    _altura.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trapecio')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            _campo('Base mayor', _mayor),
            _campo('Base menor', _menor),
            _campo('Altura', _altura),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                    onPressed: () => _calcular(true),
                    child: const Text('Calcular área')),
                ElevatedButton(
                    onPressed: () => _calcular(false),
                    child: const Text('Perímetro')),
              ],
            ),
            const SizedBox(height: 20),
            Text(_resultado, style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            CustomPaint(size: const Size(200, 100), painter: TrapecioPainter()),
          ],
        ),
      ),
    );
  }
}