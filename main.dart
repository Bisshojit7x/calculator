import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SimpleCalculator(),
    );
  }
}

class SimpleCalculator extends StatefulWidget {
  @override
  _SimpleCalculatorState createState() => _SimpleCalculatorState();
}

class _SimpleCalculatorState extends State<SimpleCalculator> {
  String expression = ""; 

  buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        expression = ""; 
      } else if (buttonText == "=") {
        if (expression.isNotEmpty) {
          try {
            String finalExpression = expression.replaceAll('×', '*').replaceAll('÷', '/');
            double result = _evaluateExpression(finalExpression);
            
            if (result % 1 == 0) {
              expression = result.toInt().toString();
            } else {
              expression = result.toString();
            }
          } catch (e) {
            expression = "Error";
          }
        }
      } else {
        if (_isOperator(buttonText) && expression.isNotEmpty && _isOperator(expression[expression.length - 1])) {
          expression = expression.substring(0, expression.length - 1) + buttonText;
        } else {
          if (expression.isEmpty && _isOperator(buttonText)) {
            if (buttonText == "-") expression += buttonText; 
          } else {
            expression += buttonText;
          }
        }
      }
    });
  }

  bool _isOperator(String char) {
    return char == "+" || char == "-" || char == "×" || char == "÷";
  }

  double _evaluateExpression(String expr) {
    try {
      List<String> tokens = [];
      String number = "";
      
      for (int i = 0; i < expr.length; i++) {
        String char = expr[i];
        if (char == '+' || char == '-' || char == '*' || char == '/') {
          if (number.isNotEmpty) {
            tokens.add(number);
            number = "";
          }
          tokens.add(char);
        } else {
          number += char;
        }
      }
      if (number.isNotEmpty) tokens.add(number);

      for (int i = 0; i < tokens.length; i++) {
        if (tokens[i] == '*' || tokens[i] == '/') {
          double left = double.parse(tokens[i - 1]);
          double right = double.parse(tokens[i + 1]);
          double res = tokens[i] == '*' ? left * right : left / right;
          tokens[i - 1] = res.toString();
          tokens.removeAt(i);
          tokens.removeAt(i);
          i--;
        }
      }

      double total = double.parse(tokens[0]);
      for (int i = 1; i < tokens.length; i += 2) {
        String op = tokens[i];
        double nextVal = double.parse(tokens[i + 1]);
        if (op == '+') total += nextVal;
        if (op == '-') total -= nextVal;
      }
      return total;
    } catch (e) {
      throw Exception();
    }
  }

  Widget buildButton(String buttonText, Color buttonColor, Color textColor) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            padding: EdgeInsets.symmetric(vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          onPressed: () => buttonPressed(buttonText),
          child: Text(
            buttonText,
            style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold, color: textColor),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Bisshojit7x'),
        backgroundColor: Colors.blueGrey[900],
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
                child: Text(
                  expression.isEmpty ? "0" : expression,
                  style: TextStyle(fontSize: 44.0, fontWeight: FontWeight.bold, color: Colors.blueGrey[900]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Divider(height: 1),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Column(
                children: [
                  Row(children: [
                    buildButton("C", Colors.redAccent, Colors.white),
                    buildButton("÷", Colors.orange, Colors.white),
                  ]),
                  Row(children: [
                    buildButton("7", Colors.white, Colors.black),
                    buildButton("8", Colors.white, Colors.black),
                    buildButton("9", Colors.white, Colors.black),
                    buildButton("×", Colors.orange, Colors.white),
                  ]),
                  Row(children: [
                    buildButton("4", Colors.white, Colors.black),
                    buildButton("5", Colors.white, Colors.black),
                    buildButton("6", Colors.white, Colors.black),
                    buildButton("-", Colors.orange, Colors.white),
                  ]),
                  Row(children: [
                    buildButton("1", Colors.white, Colors.black),
                    buildButton("2", Colors.white, Colors.black),
                    buildButton("3", Colors.white, Colors.black),
                    buildButton("+", Colors.orange, Colors.white),
                  ]),
                  Row(children: [
                    buildButton(".", Colors.white, Colors.black),
                    buildButton("0", Colors.white, Colors.black),
                    buildButton("=", Colors.teal, Colors.white),
                  ]),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
