import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'dart:math' as math;

class ExamCalculator extends StatefulWidget {
  const ExamCalculator({super.key});

  @override
  State<ExamCalculator> createState() => _ExamCalculatorState();
}

class _ExamCalculatorState extends State<ExamCalculator> {
  String _expression = '';
  String _result = '0';

  void _onPressed(String text) {
    setState(() {
      if (text == 'C') {
        _expression = '';
        _result = '0';
      } else if (text == '⌫') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
      } else if (text == '=') {
        _calculateResults();
      } else if (text == '.') {
        final parts = _expression.split(RegExp(r'[\+\-\×\÷\(\)\^]'));
        final lastPart = parts.isNotEmpty ? parts.last : '';
        if (!lastPart.contains('.')) {
          if (_expression.isEmpty ||
              RegExp(r'[\+\-\×\÷\(\)\^]$').hasMatch(_expression)) {
            _expression += '0.';
          } else {
            _expression += '.';
          }
        }
      } else {
        if (['sin', 'cos', 'tan', 'log', 'sqrt'].contains(text)) {
          _expression += '$text(';
        } else {
          _expression += text;
        }
      }
    });
  }

  /// Auto-close any unclosed brackets
  String _autoCloseBrackets(String expr) {
    int open = '('.allMatches(expr).length;
    int close = ')'.allMatches(expr).length;
    if (open > close) {
      expr += ')' * (open - close);
    }
    return expr;
  }

  /// Replace log(...) with computed log10 value, supports nested expressions
  String _resolveLog10(String expression) {
    final logRegex = RegExp(r'log\(([^()]+)\)');
    int maxIterations = 20;
    while (logRegex.hasMatch(expression) && maxIterations-- > 0) {
      expression = expression.replaceAllMapped(logRegex, (match) {
        final inner = match.group(1)!;
        try {
          Parser p = Parser();
          Expression exp = p.parse(inner);
          ContextModel cm = ContextModel();
          double val = exp.evaluate(EvaluationType.REAL, cm);
          if (val <= 0) return 'Error';
          double result = math.log(val) / math.log(10);
          return result.toString();
        } catch (_) {
          return 'Error';
        }
      });
      if (expression.contains('Error')) break;
    }
    return expression;
  }

  /// Convert degrees to radians for trig functions
  String _resolveTrig(String expression) {
    final trigRegex = RegExp(r'(sin|cos|tan)\(([^()]+)\)');
    int maxIterations = 20;
    while (trigRegex.hasMatch(expression) && maxIterations-- > 0) {
      expression = expression.replaceAllMapped(trigRegex, (match) {
        final fn = match.group(1)!;
        final inner = match.group(2)!;
        try {
          Parser p = Parser();
          Expression exp = p.parse(inner);
          ContextModel cm = ContextModel();
          double val = exp.evaluate(EvaluationType.REAL, cm);
          double radians = val * math.pi / 180;
          double result;
          switch (fn) {
            case 'sin':
              result = math.sin(radians);
              break;
            case 'cos':
              result = math.cos(radians);
              break;
            case 'tan':
              result = math.tan(radians);
              break;
            default:
              return 'Error';
          }
          // Round near-zero values to avoid floating point noise e.g. sin(180)
          if (result.abs() < 1e-10) result = 0;
          return result.toString();
        } catch (_) {
          return 'Error';
        }
      });
      if (expression.contains('Error')) break;
    }
    return expression;
  }

  /// Resolve sqrt(...) using dart:math
  String _resolveSqrt(String expression) {
    final sqrtRegex = RegExp(r'sqrt\(([^()]+)\)');
    int maxIterations = 20;
    while (sqrtRegex.hasMatch(expression) && maxIterations-- > 0) {
      expression = expression.replaceAllMapped(sqrtRegex, (match) {
        final inner = match.group(1)!;
        try {
          Parser p = Parser();
          Expression exp = p.parse(inner);
          ContextModel cm = ContextModel();
          double val = exp.evaluate(EvaluationType.REAL, cm);
          if (val < 0) return 'Error';
          return math.sqrt(val).toString();
        } catch (_) {
          return 'Error';
        }
      });
      if (expression.contains('Error')) break;
    }
    return expression;
  }

  void _calculateResults() {
    if (_expression.isEmpty) return;

    try {
      // Step 1: Replace display symbols
      String expr = _expression.replaceAll('×', '*').replaceAll('÷', '/');

      // Step 2: Auto-close unclosed brackets (handles "log(10" → "log(10)")
      expr = _autoCloseBrackets(expr);

      // Step 3: Resolve trig functions (sin, cos, tan) in degrees
      if (expr.contains('Error')) throw Exception();
      expr = _resolveTrig(expr);

      // Step 4: Resolve sqrt
      if (expr.contains('Error')) throw Exception();
      expr = _resolveSqrt(expr);

      // Step 5: Resolve log (log base 10)
      if (expr.contains('Error')) throw Exception();
      expr = _resolveLog10(expr);

      // Step 6: Parse and evaluate remaining expression
      if (expr.contains('Error')) throw Exception();

      Parser p = Parser();
      Expression exp = p.parse(expr);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      if (eval.isNaN || eval.isInfinite) throw Exception();

      setState(() {
        // Show clean result: remove unnecessary trailing zeros
        if (eval == eval.truncateToDouble()) {
          _result = eval.toInt().toString();
        } else {
          _result = eval.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
        }
      });
    } catch (e) {
      setState(() {
        _result = "Error";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: const Color(0xFF1A1A1A),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.85,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Display Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      _expression.isEmpty ? "0" : _expression,
                      style: const TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 16,
                          fontFamily: 'Courier'),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _result,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildButtonRow(['sin', 'cos', 'tan', 'sqrt']),
                    const SizedBox(height: 8),
                    _buildButtonRow(['log', '^', '(', ')']),
                    const SizedBox(height: 12),
                    GridView.count(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      crossAxisCount: 4,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 1.3,
                      children: [
                        '7',
                        '8',
                        '9',
                        '÷',
                        '4',
                        '5',
                        '6',
                        '×',
                        '1',
                        '2',
                        '3',
                        '-',
                        '.',
                        '0',
                        '⌫',
                        '+',
                      ].map((btn) => _buildCalcButton(btn)).toList(),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3A0000),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () => _onPressed('C'),
                        child: const Text(
                          'C  (Clear All)',
                          style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D4D2B),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => _onPressed('='),
                child: const Text("=",
                    style: TextStyle(fontSize: 24, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButtonRow(List<String> buttons) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: buttons
          .map((btn) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: SizedBox(
                    height: 36,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF333333),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => _onPressed(btn),
                      child: Text(btn,
                          style: const TextStyle(
                              color: Colors.orangeAccent,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildCalcButton(String btn) {
    bool isOperator = ['÷', '×', '-', '+', '⌫'].contains(btn);
    bool isDot = btn == '.';
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isDot
            ? const Color(0xFF2A2A3A)
            : isOperator
                ? const Color(0xFF444444)
                : const Color(0xFF222222),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.zero,
      ),
      onPressed: () => _onPressed(btn),
      child: Text(
        btn,
        style: TextStyle(
          fontSize: 18,
          color: isDot ? Colors.lightBlueAccent : Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
