import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Matemática',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Calculadora Matemática'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();
  final TextEditingController _radioController = TextEditingController();
  final TextEditingController _ladoAController = TextEditingController();
  final TextEditingController _ladoBController = TextEditingController();
  final TextEditingController _ladoCController = TextEditingController();

  String _operacionSeleccionada = 'suma';
  String _resultado = '';
  String _error = '';

  // CORRECCIÓN CLAVE: Lista con Map<String, String> puro (sin IconData)
  // Esto evita el error Symbol(dartx.map) en Flutter Web
  static const List<Map<String, String>> _operaciones = [
    {'valor': 'suma',                'etiqueta': '➕  Suma'},
    {'valor': 'resta',               'etiqueta': '➖  Resta'},
    {'valor': 'multiplicacion',      'etiqueta': '✖  Multiplicación'},
    {'valor': 'division',            'etiqueta': '➗  División'},
    {'valor': 'potencia',            'etiqueta': '🔼  Potencia (aᵇ)'},
    {'valor': 'raiz',                'etiqueta': '√  Raíz Cuadrada'},
    {'valor': 'area_triangulo',      'etiqueta': '🔺  Área Triángulo'},
    {'valor': 'area_circulo',        'etiqueta': '⭕  Área Círculo'},
    {'valor': 'area_rectangulo',     'etiqueta': '⬛  Área Rectángulo'},
    {'valor': 'perimetro_triangulo', 'etiqueta': '📐  Perímetro Triángulo'},
  ];

  void _calcular() {
    setState(() {
      _resultado = '';
      _error = '';
      try {
        switch (_operacionSeleccionada) {
          case 'suma':
          case 'resta':
          case 'multiplicacion':
          case 'division':
          case 'potencia':
            _calcularBasica();
            break;
          case 'raiz':                _calcularRaiz();             break;
          case 'area_triangulo':      _calcularAreaTriangulo();    break;
          case 'area_circulo':        _calcularAreaCirculo();      break;
          case 'area_rectangulo':     _calcularAreaRectangulo();   break;
          case 'perimetro_triangulo': _calcularPerimetro();        break;
        }
      } catch (_) {
        _error = 'Por favor ingrese valores numéricos válidos.';
      }
    });
  }

  void _calcularBasica() {
    final double a = double.parse(_num1Controller.text);
    final double b = double.parse(_num2Controller.text);
    switch (_operacionSeleccionada) {
      case 'suma':
        _resultado = '$a + $b = ${a + b}';
        break;
      case 'resta':
        _resultado = '$a - $b = ${a - b}';
        break;
      case 'multiplicacion':
        _resultado = '$a × $b = ${a * b}';
        break;
      case 'division':
        if (b == 0) { _error = 'Error: No se puede dividir entre cero.'; return; }
        _resultado = '$a ÷ $b = ${(a / b).toStringAsFixed(4)}';
        break;
      case 'potencia':
        _resultado = '$a ^ $b = ${pow(a, b)}';
        break;
    }
  }

  void _calcularRaiz() {
    final double a = double.parse(_num1Controller.text);
    if (a < 0) { _error = 'No se puede calcular √ de un número negativo.'; return; }
    _resultado = '√$a = ${sqrt(a).toStringAsFixed(6)}';
  }

  void _calcularAreaTriangulo() {
    final double base   = double.parse(_baseController.text);
    final double altura = double.parse(_alturaController.text);
    if (base <= 0 || altura <= 0) { _error = 'Los valores deben ser mayores a 0.'; return; }
    _resultado = 'Área = (base × altura) / 2\n= ($base × $altura) / 2\n= ${((base * altura) / 2).toStringAsFixed(4)} u²';
  }

  void _calcularAreaCirculo() {
    final double radio = double.parse(_radioController.text);
    if (radio <= 0) { _error = 'El radio debe ser mayor a 0.'; return; }
    _resultado = 'Área = π × r²\n= π × $radio²\n= ${(pi * radio * radio).toStringAsFixed(4)} u²';
  }

  void _calcularAreaRectangulo() {
    final double base   = double.parse(_baseController.text);
    final double altura = double.parse(_alturaController.text);
    if (base <= 0 || altura <= 0) { _error = 'Los valores deben ser mayores a 0.'; return; }
    _resultado = 'Área = base × altura\n= $base × $altura\n= ${(base * altura).toStringAsFixed(4)} u²';
  }

  void _calcularPerimetro() {
    final double a = double.parse(_ladoAController.text);
    final double b = double.parse(_ladoBController.text);
    final double c = double.parse(_ladoCController.text);
    if (a <= 0 || b <= 0 || c <= 0) { _error = 'Los lados deben ser mayores a 0.'; return; }
    if (a + b <= c || a + c <= b || b + c <= a) {
      _error = 'Los lados ingresados no forman un triángulo válido.'; return;
    }
    _resultado = 'Perímetro = a + b + c\n= $a + $b + $c\n= ${(a + b + c).toStringAsFixed(4)} u';
  }

  void _limpiar() {
    setState(() {
      _num1Controller.clear();
      _num2Controller.clear();
      _baseController.clear();
      _alturaController.clear();
      _radioController.clear();
      _ladoAController.clear();
      _ladoBController.clear();
      _ladoCController.clear();
      _resultado = '';
      _error = '';
    });
  }

  String get _formula {
    const Map<String, String> f = {
      'suma':                'A + B',
      'resta':               'A - B',
      'multiplicacion':      'A × B',
      'division':            'A ÷ B',
      'potencia':            'A ^ B',
      'raiz':                '√A',
      'area_triangulo':      '(base × altura) / 2',
      'area_circulo':        'π × r²',
      'area_rectangulo':     'base × altura',
      'perimetro_triangulo': 'a + b + c',
    };
    return f[_operacionSeleccionada] ?? '';
  }

  Widget _buildInputFields() {
    Widget field(TextEditingController ctrl, String label, String hint) =>
        TextField(
          controller: ctrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Colors.deepPurple.shade50,
          ),
        );
    const gap = SizedBox(height: 12);

    switch (_operacionSeleccionada) {
      case 'raiz':
        return field(_num1Controller, 'Número', 'Ej: 16');
      case 'area_triangulo':
      case 'area_rectangulo':
        return Column(children: [
          field(_baseController, 'Base', 'Ej: 5'), gap,
          field(_alturaController, 'Altura', 'Ej: 3'),
        ]);
      case 'area_circulo':
        return field(_radioController, 'Radio', 'Ej: 7');
      case 'perimetro_triangulo':
        return Column(children: [
          field(_ladoAController, 'Lado A', 'Ej: 3'), gap,
          field(_ladoBController, 'Lado B', 'Ej: 4'), gap,
          field(_ladoCController, 'Lado C', 'Ej: 5'),
        ]);
      default:
        return Column(children: [
          field(_num1Controller, 'Número A', 'Ej: 10'), gap,
          field(_num2Controller, 'Número B', 'Ej: 5'),
        ]);
    }
  }

  @override
  void dispose() {
    _num1Controller.dispose(); _num2Controller.dispose();
    _baseController.dispose(); _alturaController.dispose();
    _radioController.dispose();
    _ladoAController.dispose(); _ladoBController.dispose(); _ladoCController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: color.primary,
        foregroundColor: Colors.white,
        title: Text(widget.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Selector de operación
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Selecciona una operación',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color.primary)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _operaciones.map((op) {
                        final bool sel = _operacionSeleccionada == op['valor'];
                        return ChoiceChip(
                          label: Text(op['etiqueta']!),
                          selected: sel,
                          selectedColor: color.primary,
                          labelStyle: TextStyle(
                            color: sel ? Colors.white : Colors.black87,
                            fontWeight: sel ? FontWeight.bold : FontWeight.normal,
                          ),
                          onSelected: (_) => setState(() {
                            _operacionSeleccionada = op['valor']!;
                            _resultado = ''; _error = '';
                          }),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            // Fórmula
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: color.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.primary.withOpacity(0.3)),
              ),
              child: Text('Fórmula:  $_formula',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: color.primary)),
            ),

            const SizedBox(height: 14),

            // Campos de entrada
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ingresa los valores',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color.primary)),
                    const SizedBox(height: 12),
                    _buildInputFields(),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            // Botones
            Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: _calcular,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Calcular', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _limpiar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade400,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Limpiar', style: TextStyle(fontSize: 16)),
              ),
            ]),

            const SizedBox(height: 14),

            // Resultado
            if (_resultado.isNotEmpty)
              Card(
                elevation: 4,
                color: Colors.green.shade50,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(children: [
                    Text('✅  Resultado',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green.shade700)),
                    const SizedBox(height: 8),
                    Text(_resultado,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green.shade800)),
                  ]),
                ),
              ),

            if (_error.isNotEmpty)
              Card(
                elevation: 4,
                color: Colors.red.shade50,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('⚠️  $_error',
                      style: TextStyle(fontSize: 14, color: Colors.red.shade800, fontWeight: FontWeight.w500)),
                ),
              ),

            const SizedBox(height: 24),
            Center(
              child: Text('Eusebio Frank, Oviedo Turpo',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500, fontStyle: FontStyle.italic)),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}