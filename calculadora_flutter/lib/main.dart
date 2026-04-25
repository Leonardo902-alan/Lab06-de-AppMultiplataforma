// Sección B: Calculadora Flutter
// GitHub: https://github.com/Leonardo902-alan/Lab06-de-AppMultiplataforma

import 'package:flutter/material.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: Calculadora()),
);

class Calculadora extends StatefulWidget {
  const Calculadora({super.key});
  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  // Estado
  String display = '0';
  double n1 = 0;
  String op = '';
  bool esperar = false;

  // Colores
  static const fondo = Color(0xFF0D1F1A);
  static const teclado = Color(0xFF122B24);
  static const blanco = Color(0xFFDFF5EC);
  static const verde = Color(0xFF2ECC71);
  static const teal = Color(0xFF1ABC9C);
  static const amarillo = Color(0xFFF1C40F);
  static const rojo = Color(0xFFE74C3C);

  // Lógica al presionar un botón
  void _tap(String v) => setState(() {
    if (v == 'C') {
      display = '0';
      n1 = 0;
      op = '';
      esperar = false;
      return;
    }

    if (v == '=') {
      if (op.isEmpty) return;
      double n2 = double.parse(display);
      double r = op == '+'
          ? n1 + n2
          : op == '-'
          ? n1 - n2
          : op == '×'
          ? n1 * n2
          : n2 != 0
          ? n1 / n2
          : 0;
      display = r == r.truncateToDouble()
          ? r.toInt().toString()
          : r
                .toStringAsFixed(4)
                .replaceAll(RegExp(r'0+$'), '')
                .replaceAll(RegExp(r'\.$'), '');
      op = '';
      esperar = true;
      return;
    }

    if ('+-×/'.contains(v)) {
      n1 = double.parse(display);
      op = v;
      esperar = true;
      return;
    }

    if (v == '.' && display.contains('.')) return;
    display = (esperar || display == '0') && v != '.' ? v : display + v;
    esperar = false;
    if (display.length > 12) display = display.substring(0, 12);
  });

  // Widget de botón
  Widget _btn(String label, Color bg, {int flex = 1}) => Expanded(
    flex: flex,
    child: Padding(
      padding: const EdgeInsets.all(6),
      child: ElevatedButton(
        onPressed: () => _tap(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: bg == blanco ? fondo : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 22),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        child: Text(label),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: fondo,
    body: SafeArea(
      child: Column(
        children: [
          // Pantalla
          Expanded(
            flex: 3,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: FittedBox(
                  child: Text(
                    display,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 72,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Teclado
          Expanded(
            flex: 6,
            child: Container(
              decoration: BoxDecoration(
                color: teclado,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: verde.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
              child: Column(
                children: [
                  for (var fila in [
                    [('7', blanco), ('8', blanco), ('9', blanco), ('/', teal)],
                    [('4', blanco), ('5', blanco), ('6', blanco), ('×', verde)],
                    [('1', blanco), ('2', blanco), ('3', blanco), ('-', teal)],
                    [('0', blanco), ('.', blanco), ('+', verde)],
                  ])
                    Expanded(
                      child: Row(
                        children: [for (var b in fila) _btn(b.$1, b.$2)],
                      ),
                    ),
                  Expanded(
                    child: Row(
                      children: [_btn('C', rojo), _btn('=', amarillo, flex: 2)],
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
