import 'package:flutter/material.dart';

class  CalculatorButton extends StatelessWidget {

  final String label;
  final VoidCallback onTap;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    if (label.isEmpty) {
      return const SizedBox();
    }

    return Material(
      color: _getButtonColor(),
      borderRadius: BorderRadius.circular(40),
      child: InkWell(
        borderRadius: BorderRadius.circular(40),
        onTap: onTap,
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 24,
              color: _getTextColor(),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
  Color _getButtonColor() {
    if (label == 'C' || label == 'DEL') {
      return Colors.grey.shade700;
    }

    if (label == '=' ||
        label == '+' ||
        label == '-' ||
        label == '*' ||
        label == '/' ||
        label == '%') {
      return Colors.orange;
    }

    return Colors.grey.shade900;
  }

  Color _getTextColor() {
    return Colors.white;
  }
}
