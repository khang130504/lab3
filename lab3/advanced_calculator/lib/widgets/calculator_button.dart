// lib/widgets/calculator_button.dart
import 'package:flutter/material.dart';
import '../utils/constants.dart'; // ← THÊM DÒNG NÀY (QUAN TRỌNG NHẤT!)

class CalculatorButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Xác định màu nền nút
    Color bg = backgroundColor ??
        (operators.contains(text)
            ? theme.hintColor // nút toán tử: +, -, ×, ÷, =, % → màu accent
            : memoryButtons.contains(text)
                ? Colors.purple.shade400 // nút M+, M-, MR, MC
                : theme.canvasColor // nút số và nút thường
        );

    return GestureDetector(
      onTap: onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: textColor ?? Colors.white,
            fontFamily: 'Roboto', // sẽ đẹp khi bạn thêm font
          ),
        ),
      ),
    );
  }
}
