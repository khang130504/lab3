// lib/screens/calculator_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/calculator_provider.dart';
import '../providers/history_provider.dart';
import '../providers/theme_provider.dart';
import '../widgets/display_widget.dart';
import '../widgets/calculator_button.dart';
import '../utils/constants.dart';
import '../models/calculator_mode.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  bool _showHistory = false;

  @override
  Widget build(BuildContext context) {
    final calc = context.watch<CalculatorProvider>();
    final historyProv = context.read<HistoryProvider>();
    final themeProv = context.read<ThemeProvider>();

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Stack(
            children: [
              Column(
                children: [
                  // ================= DISPLAY =================
                  DisplayWidget(
                    expression: calc.expression,
                    result: calc.result,
                    hasMemory: calc.hasMemory,
                    angleMode: calc.angleMode,
                  ),

                  // ================= NÚT HISTORY + THEME GÓC TRÊN =================
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () =>
                              setState(() => _showHistory = !_showHistory),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.black87,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.history,
                                    color: Colors.white, size: 16),
                                const SizedBox(width: 6),
                                const Text('History',
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 13)),
                                Consumer<HistoryProvider>(
                                  builder: (context, h, _) => h.history.isEmpty
                                      ? const SizedBox()
                                      : Text(' (${h.history.length})',
                                          style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 11)),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        FloatingActionButton.small(
                          heroTag: "theme",
                          backgroundColor:
                              Theme.of(context).hintColor.withOpacity(0.9),
                          onPressed: themeProv.toggleTheme,
                          child: Icon(
                              themeProv.isDark
                                  ? Icons.light_mode
                                  : Icons.dark_mode,
                              color: Colors.white,
                              size: 16),
                        ),
                      ],
                    ),
                  ),

                  // ================= MODE SELECTOR =================
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    color: Theme.of(context)
                        .cardColor, // ĐÃ SỬA LỖI cardCardColor → cardColor
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: CalculatorMode.values.map((mode) {
                        return ChoiceChip(
                          label: Text(mode.name.toUpperCase(),
                              style: const TextStyle(fontSize: 12.5)),
                          selected: calc.mode == mode,
                          onSelected: (_) => calc.changeMode(mode),
                          selectedColor: Theme.of(context).hintColor,
                          backgroundColor:
                              Theme.of(context).canvasColor.withOpacity(0.4),
                        );
                      }).toList(),
                    ),
                  ),

                  // ================= BÀN PHÍM FULL 5 HÀNG – KHÔNG BỊ CẮT =================
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      child: GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: calc.mode == CalculatorMode.basic ? 20 : 36,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                              calc.mode == CalculatorMode.basic ? 4 : 6,
                          childAspectRatio: calc.mode == CalculatorMode.basic
                              ? 1.38 // Đảm bảo hiện đủ 5 hàng
                              : 1.18,
                          mainAxisSpacing: 7,
                          crossAxisSpacing: 7,
                        ),
                        itemBuilder: (context, i) {
                          final buttons = calc.mode == CalculatorMode.basic
                              ? basicButtons
                              : scientificButtons;
                          return CalculatorButton(
                            text: buttons[i],
                            onPressed: () =>
                                _handleButton(buttons[i], calc, historyProv),
                          );
                        },
                      ),
                    ),
                  ),

                  // Khoảng trống nhỏ dưới cùng
                  const SizedBox(height: 12),
                ],
              ),

              // ================= PANEL HISTORY =================
              if (_showHistory)
                GestureDetector(
                  onTap: () => setState(() => _showHistory = false),
                  child: Container(color: Colors.black.withOpacity(0.7)),
                ),

              if (_showHistory)
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Material(
                      color: Colors.transparent,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                        height: MediaQuery.of(context).size.height * 0.58,
                        decoration: BoxDecoration(
                          color: Colors.black87,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20)),
                              ),
                              child: Row(
                                children: [
                                  const Text('History',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 19,
                                          fontWeight: FontWeight.bold)),
                                  const Spacer(),
                                  IconButton(
                                    icon: const Icon(Icons.close,
                                        color: Colors.white),
                                    onPressed: () =>
                                        setState(() => _showHistory = false),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Consumer<HistoryProvider>(
                                builder: (context, hist, _) {
                                  if (hist.history.isEmpty) {
                                    return const Center(
                                        child: Text('No history yet',
                                            style:
                                                TextStyle(color: Colors.grey)));
                                  }
                                  return ListView.builder(
                                    padding: const EdgeInsets.all(10),
                                    itemCount: hist.history.length,
                                    itemBuilder: (context, i) {
                                      final item = hist.history[i];
                                      return Card(
                                        color: Colors.white.withOpacity(0.1),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 4),
                                        child: ListTile(
                                          title: Text(item.expression,
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 16)),
                                          subtitle: Text('= ${item.result}',
                                              style: const TextStyle(
                                                  color: Colors.cyan,
                                                  fontSize: 17)),
                                          onTap: () {
                                            calc.input(item.expression);
                                            setState(
                                                () => _showHistory = false);
                                          },
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleButton(
      String btn, CalculatorProvider calc, HistoryProvider history) {
    if (btn == 'C') {
      calc.clear();
    } else if (btn == 'CE') {
      calc.clearEntry();
    } else if (btn == '=') {
      calc.calculate();
      if (calc.result != 'Error' && calc.expression.isNotEmpty) {
        history.add(calc.expression, calc.result);
      }
    } else if (memoryButtons.contains(btn)) {
      if (btn == 'MC') calc.memoryClear();
      if (btn == 'MR') calc.memoryRecall();
      if (btn == 'M+') calc.memoryAdd();
      if (btn == 'M-') calc.memorySubtract();
    } else if (btn == 'DEG/RAD') {
      calc.toggleAngleMode();
    } else {
      calc.input(btn);
    }
  }
}
