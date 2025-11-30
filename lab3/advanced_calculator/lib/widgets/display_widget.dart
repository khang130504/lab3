// lib/widgets/display_widget.dart
import 'package:flutter/material.dart';
import '../providers/calculator_provider.dart'; // ← THÊM DÒNG NÀY

class DisplayWidget extends StatelessWidget {
  final String expression;
  final String result;
  final bool hasMemory;
  final AngleMode angleMode;

  const DisplayWidget({
    super.key,
    required this.expression,
    required this.result,
    required this.hasMemory,
    required this.angleMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (hasMemory)
                const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Text('M',
                      style: TextStyle(color: Colors.amber, fontSize: 20)),
                ),
              Text(
                angleMode == AngleMode.degrees ? 'DEG' : 'RAD',
                style: const TextStyle(color: Colors.cyan, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              expression.isEmpty ? '0' : expression,
              style: const TextStyle(fontSize: 32, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            result,
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w300,
              fontFamily: 'Roboto',
            ),
          ),
        ],
      ),
    );
  }
}
