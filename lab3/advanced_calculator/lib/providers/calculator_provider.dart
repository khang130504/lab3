import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'dart:math';
import '../models/calculator_mode.dart';

enum AngleMode { degrees, radians }

class CalculatorProvider extends ChangeNotifier {
  String _expression = '';
  String _result = '0';
  CalculatorMode _mode = CalculatorMode.basic;
  AngleMode _angleMode = AngleMode.degrees;
  double _memory = 0.0;

  String get expression => _expression.isEmpty ? '0' : _expression;
  String get result => _result;
  CalculatorMode get mode => _mode;
  AngleMode get angleMode => _angleMode;
  bool get hasMemory => _memory != 0.0;

  void changeMode(CalculatorMode m) {
    _mode = m;
    clear();
    notifyListeners();
  }

  void toggleAngleMode() {
    _angleMode =
        _angleMode == AngleMode.degrees ? AngleMode.radians : AngleMode.degrees;
    notifyListeners();
  }

  void input(String value) {
    if (_result == 'Error') _result = '0';
    _expression += value;
    notifyListeners();
  }

  void clear() {
    _expression = '';
    _result = '0';
    notifyListeners();
  }

  void clearEntry() {
    if (_expression.isNotEmpty) {
      _expression = _expression.substring(0, _expression.length - 1);
      notifyListeners();
    }
  }

  void memoryClear() {
    _memory = 0.0;
    notifyListeners();
  }

  void memoryRecall() {
    _expression += _memory.toStringAsFixed(0);
    notifyListeners();
  }

  void memoryAdd() {
    calculate();
    _memory += double.tryParse(_result) ?? 0;
    notifyListeners();
  }

  void memorySubtract() {
    calculate();
    _memory -= double.tryParse(_result) ?? 0;
    notifyListeners();
  }

  void calculate() {
    try {
      String exp = _expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('π', 'pi')
          .replaceAll('e', 'e');

      // Xử lý sin, cos, tan theo độ/radian
      if (_angleMode == AngleMode.degrees) {
        exp = exp.replaceAllMapped(
            RegExp(r'sin\(([^)]+)\)'), (m) => 'sin(${m[1]}*pi/180)');
        exp = exp.replaceAllMapped(
            RegExp(r'cos\(([^)]+)\)'), (m) => 'cos(${m[1]}*pi/180)');
        exp = exp.replaceAllMapped(
            RegExp(r'tan\(([^)]+)\)'), (m) => 'tan(${m[1]}*pi/180)');
      }

      Parser p = Parser();
      Expression parsed = p.parse(exp);

      ContextModel cm = ContextModel();
      cm.bindVariable(Variable('pi'), Number(pi));
      cm.bindVariable(Variable('e'), Number(e));

      double eval = parsed.evaluate(EvaluationType.REAL, cm);
      _result = _formatResult(eval);
    } catch (e) {
      _result = 'Error';
    }
    notifyListeners();
  }

  String _formatResult(double value) {
    if (value.isInfinite || value.isNaN) return 'Error';
    if (value == value.truncate()) return value.toInt().toString();
    String s = value.toStringAsFixed(10).replaceAll(RegExp(r'0+$'), '');
    if (s.endsWith('.')) s = s.substring(0, s.length - 1);
    return s;
  }
}
