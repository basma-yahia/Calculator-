import 'package:caculator_app/constants/calculatorButtons.dart';
import 'package:caculator_app/services/calculatorService.dart';
import 'package:caculator_app/widgets/caculatorButton.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Calculatorscreen extends StatefulWidget {
  const Calculatorscreen({super.key});

  @override
  State<Calculatorscreen> createState() => _CalculatorscreenState();
}

class _CalculatorscreenState extends State<Calculatorscreen> {
  String displayText = '0';
  String expression = '';
  bool isResultShown = false;
  bool canAddDecimal() {
    List<String> parts = expression.split(RegExp(r'[+\-*/%]'));

    String currentNumber = parts.last;

    return !currentNumber.contains('.');
  }

  void onButtonPressed(String value) {
    setState(() {
      if (value.isEmpty) return;

      if (value == 'C') {
        displayText = '0';
        expression = '';
      } else if (value == 'DEL') {
        if (expression.isNotEmpty) {
          expression = expression.substring(0, expression.length - 1);
        }

        displayText = expression.isEmpty ? '0' : expression;
      } else if (value == '=') {
        calculateResult();
      } else {
        if (expression.isEmpty && ['+', '*', '/', '%'].contains(value)) {
          return;
        }
        if (isResultShown) {
          if (['+', '-', '*', '/', '%'].contains(value)) {
            expression = displayText + value;
            displayText = expression;
            isResultShown = false;
            return;
          } else {
            displayText = value;
            expression = value;
            isResultShown = false;
            return;
          }
        }
        if (expression.isNotEmpty &&
            isOperator(value) &&
            isOperator(expression[expression.length - 1])) {
          return;
        }
        if (value == '.' &&
            (expression.isEmpty ||
                isOperator(expression[expression.length - 1]))) {
          displayText += '0.';
          expression += '0.';
          return;
        }
        if (displayText == '0' && value != '.') {
          displayText = value;
          expression = value;
        } else {
          displayText += value;
          expression += value;
        }
      }
    });
  }

  bool isOperator(String value) {
    return ['+', '-', '*', '/', '%'].contains(value);
  }

  void calculateResult() {
    String result = CalculatorService.calculate(expression);

    setState(() {
      displayText = result;
      isResultShown = true;

      if (result != 'Error') {
        expression = result;
      } else {
        expression = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 150,
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Text(
                  displayText,
                  style: const TextStyle(
                    fontSize: 64,
                    color: Colors.white,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 2,
              child: GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: buttons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 1.2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return CalculatorButton(
                    label: buttons[index],
                    onTap: () {
                      onButtonPressed(buttons[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
