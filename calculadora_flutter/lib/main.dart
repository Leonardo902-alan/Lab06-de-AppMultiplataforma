import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      home: const CalculadoraScreen(),
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String _display = '0';
  double _primerNumero = 0;
  String _operador = '';
  bool _esperandoSegundoNumero = false;
  bool _resultadoMostrado = false;

  static const Color _fondoPantalla = Color(0xFF0D1F1A);
  static const Color _fondoBotones = Color(0xFF122B24);
  static const Color _blancoBoton = Color(0xFFDFF5EC);
  static const Color _verde = Color(0xFF2ECC71);
  static const Color _teal = Color(0xFF1ABC9C);
  static const Color _amarillo = Color(0xFFF1C40F);
  static const Color _rojo = Color(0xFFE74C3C);
  static const Color _textoDark = Color(0xFF0D1F1A);

  void _presionarBoton(String valor) {
    setState(() {
      if (valor == 'C') {
        _display = '0';
        _primerNumero = 0;
        _operador = '';
        _esperandoSegundoNumero = false;
        _resultadoMostrado = false;
        return;
      }

      if (valor == '=') {
        if (_operador.isNotEmpty && !_esperandoSegundoNumero) {
          double b = double.tryParse(_display) ?? 0;
          double r = _calcular(_primerNumero, b, _operador);
          _display = _formatear(r);
          _operador = '';
          _resultadoMostrado = true;
        }
        return;
      }

      if (['+', '-', '×', '/'].contains(valor)) {
        _primerNumero = double.tryParse(_display) ?? 0;
        _operador = valor;
        _esperandoSegundoNumero = true;
        _resultadoMostrado = false;
        return;
      }

      if (valor == '.') {
        if (_esperandoSegundoNumero) {
          _display = '0.';
          _esperandoSegundoNumero = false;
          return;
        }
        if (!_display.contains('.')) _display = '$_display.';
        return;
      }

      if (_esperandoSegundoNumero || _resultadoMostrado) {
        _display = valor;
        _esperandoSegundoNumero = false;
        _resultadoMostrado = false;
      } else {
        _display = (_display == '0') ? valor : '$_display$valor';
      }
      if (_display.length > 12) _display = _display.substring(0, 12);
    });
  }

  double _calcular(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '/':
        return b != 0 ? a / b : double.nan;
      default:
        return b;
    }
  }

  String _formatear(double v) {
    if (v.isNaN || v.isInfinite) return 'Error';
    if (v == v.truncateToDouble()) return v.toInt().toString();
    String s = v
        .toStringAsFixed(8)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
    return s;
  }

  Widget _boton({
    required String label,
    required Color fondo,
    required Color textoColor,
    int flex = 1,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(7),
        child: ElevatedButton(
          onPressed: () => _presionarBoton(label),
          style: ElevatedButton.styleFrom(
            backgroundColor: fondo,
            foregroundColor: textoColor,
            elevation: 6,
            shadowColor: Colors.black54,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          child: Text(label),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fondoPantalla,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                color: _fondoPantalla,
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 20,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (_operador.isNotEmpty)
                      Text(
                        _operador,
                        style: TextStyle(
                          color: _verde.withOpacity(0.7),
                          fontSize: 28,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        _display,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 72,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 6,
              child: Container(
                decoration: BoxDecoration(
                  color: _fondoBotones,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _verde.withOpacity(0.2),
                      blurRadius: 24,
                      offset: const Offset(0, -6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.fromLTRB(10, 18, 10, 10),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          _boton(
                            label: '7',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '8',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '9',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '/',
                            fondo: _teal,
                            textoColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _boton(
                            label: '4',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '5',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '6',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '×',
                            fondo: _verde,
                            textoColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _boton(
                            label: '1',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '2',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '3',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '-',
                            fondo: _teal,
                            textoColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _boton(
                            label: '0',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '.',
                            fondo: _blancoBoton,
                            textoColor: _textoDark,
                          ),
                          _boton(
                            label: '+',
                            fondo: _verde,
                            textoColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          _boton(
                            label: 'C',
                            fondo: _rojo,
                            textoColor: Colors.white,
                            flex: 1,
                          ),
                          _boton(
                            label: '=',
                            fondo: _amarillo,
                            textoColor: _textoDark,
                            flex: 2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
