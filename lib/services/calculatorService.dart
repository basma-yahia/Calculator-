import 'package:math_expressions/math_expressions.dart';

class CalculatorService {
  static String calculate(String expression) {
    String displayText;
    try {
      String finalExpression = expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('%', '/100');

      ShuntingYardParser p = ShuntingYardParser();
      Expression exp = p.parse(finalExpression);
      ContextModel cm = ContextModel();

      double eval = exp.evaluate(EvaluationType.REAL, cm);

      if (eval == eval.toInt()) {
        displayText = eval.toInt().toString();
      } else {
        displayText = eval.toStringAsFixed(4);

        displayText = displayText.replaceAll(RegExp(r'([.]*0+)$'), '');
      }
    } catch (e) {
      displayText = 'Error';
    }
    return displayText;
  }
}
