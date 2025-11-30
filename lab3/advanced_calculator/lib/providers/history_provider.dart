import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/history_item.dart';

class HistoryProvider extends ChangeNotifier {
  List<HistoryItem> _history = [];

  List<HistoryItem> get history => List.unmodifiable(_history);

  HistoryProvider() {
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('calc_history');
    if (data != null) {
      final List<dynamic> json = jsonDecode(data);
      _history = json.map((e) => HistoryItem.fromJson(e)).toList();
      notifyListeners();
    }
  }

  Future<void> add(String exp, String res) async {
    _history.insert(0,
        HistoryItem(expression: exp, result: res, timestamp: DateTime.now()));
    if (_history.length > 50) _history.removeLast();
    await _saveHistory();
    notifyListeners();
  }

  Future<void> clear() async {
    _history.clear();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('calc_history');
    notifyListeners();
  }

  Future<void> _saveHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String data = jsonEncode(_history.map((e) => e.toJson()).toList());
    await prefs.setString('calc_history', data);
  }
}
