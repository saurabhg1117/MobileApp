import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _output = '0';
  String _expression = '';
  double _num1 = 0;
  double _num2 = 0;
  String _operand = '';

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _output = '0';
        _expression = '';
        _num1 = 0;
        _num2 = 0;
        _operand = '';
      } else if (buttonText == '+' || buttonText == '-' || buttonText == 'x' || buttonText == '/') {
        _num1 = double.parse(_output);
        _operand = buttonText;
        _expression = _output + buttonText;
        _output = '0';
      } else if (buttonText == '=') {
        _num2 = double.parse(_output);
        if (_operand == '+') {
          _output = (_num1 + _num2).toString();
        } else if (_operand == '-') {
          _output = (_num1 - _num2).toString();
        } else if (_operand == 'x') {
          _output = (_num1 * _num2).toString();
        } else if (_operand == '/') {
          if (_num2 != 0) {
            _output = (_num1 / _num2).toString();
          } else {
            _output = 'Error';
          }
        }
        _expression = '';
        _num1 = 0;
        _num2 = 0;
        _operand = '';
      } else {
        if (_output == '0') {
          _output = buttonText;
        } else {
          _output = _output + buttonText;
        }
      }
      
      // Remove trailing zeros and decimal point if not needed
      if (_output.contains('.')) {
        _output = _output.replaceAll(RegExp(r'0*$'), '');
        _output = _output.replaceAll(RegExp(r'\.$'), '');
      }
    });
  }

  Widget _buildButton(String text, Color color, Color textColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8),
        child: ElevatedButton(
          onPressed: () => _buttonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: textColor,
            padding: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: <Widget>[
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (_expression.isNotEmpty)
                  Text(
                    _expression,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.grey[400],
                    ),
                  ),
                Text(
                  _output,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.grey),
          Expanded(
            child: Column(
              children: <Widget>[
                Row(
                  children: <Widget>[
                    _buildButton('C', Colors.grey[800]!, Colors.white),
                    _buildButton('+/-', Colors.grey[800]!, Colors.white),
                    _buildButton('%', Colors.grey[800]!, Colors.white),
                    _buildButton('/', Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: <Widget>[
                    _buildButton('7', Colors.grey[700]!, Colors.white),
                    _buildButton('8', Colors.grey[700]!, Colors.white),
                    _buildButton('9', Colors.grey[700]!, Colors.white),
                    _buildButton('x', Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: <Widget>[
                    _buildButton('4', Colors.grey[700]!, Colors.white),
                    _buildButton('5', Colors.grey[700]!, Colors.white),
                    _buildButton('6', Colors.grey[700]!, Colors.white),
                    _buildButton('-', Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: <Widget>[
                    _buildButton('1', Colors.grey[700]!, Colors.white),
                    _buildButton('2', Colors.grey[700]!, Colors.white),
                    _buildButton('3', Colors.grey[700]!, Colors.white),
                    _buildButton('+', Colors.orange, Colors.white),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Expanded(
                      flex: 2,
                      child: Container(
                        margin: const EdgeInsets.all(8),
                        child: ElevatedButton(
                          onPressed: () => _buttonPressed('0'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[700],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 2,
                          ),
                          child: const Text(
                            '0',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    _buildButton('.', Colors.grey[700]!, Colors.white),
                    _buildButton('=', Colors.orange, Colors.white),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

