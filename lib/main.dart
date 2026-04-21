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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _display = '0';
  bool _shouldResetDisplay = false;

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _display = '0';
        _shouldResetDisplay = false;
      } else if (value == '=') {
        // Calculate the entire expression
        _display = _evaluateExpression(_display);
        _shouldResetDisplay = true;
      } else if (['+', '-', '*', '/'].contains(value)) {
        // Append operator to display
        if (_shouldResetDisplay) {
          _display = '$_display $value';
          _shouldResetDisplay = false;
        } else {
          _display = '$_display $value';
        }
      } else {
        // Handle numbers and decimal point
        if (_shouldResetDisplay) {
          _display = value;
          _shouldResetDisplay = false;
        } else if (_display == '0' && value != '.') {
          _display = value;
        } else if (value == '.' && _display.contains('.')) {
          // Prevent multiple decimals
          return;
        } else {
          _display += value;
        }
      }
    });
  }

  String _evaluateExpression(String expression) {
    // Split by operators while keeping them
    List<String> tokens = [];
    String current = '';
    
    for (int i = 0; i < expression.length; i++) {
      String char = expression[i];
      
      if (['+', '-', '*', '/'].contains(char) && current.trim().isNotEmpty) {
        tokens.add(current.trim());
        tokens.add(char);
        current = '';
      } else {
        current += char;
      }
    }
    
    if (current.trim().isNotEmpty) {
      tokens.add(current.trim());
    }

    // Evaluate left to right
    if (tokens.isEmpty) return '0';
    
    double result = double.parse(tokens[0]);
    
    for (int i = 1; i < tokens.length; i += 2) {
      if (i + 1 < tokens.length) {
        String op = tokens[i];
        double nextNum = double.parse(tokens[i + 1]);
        
        switch (op) {
          case '+':
            result += nextNum;
            break;
          case '-':
            result -= nextNum;
            break;
          case '*':
            result *= nextNum;
            break;
          case '/':
            result = nextNum != 0 ? result / nextNum : 0;
            break;
        }
      }
    }

    // Return whole number if no decimal needed
    if (result == result.toInt()) {
      return result.toInt().toString();
    } else {
      return result.toString();
    }
  }

  void _backspace() {
    setState(() {
      if (_display.isEmpty || _display == '0') return;
      
      // Remove last character
      _display = _display.substring(0, _display.length - 1);
      
      // If display becomes empty or only spaces, set to '0'
      if (_display.isEmpty || _display.trim().isEmpty) {
        _display = '0';
      }
    });
  }

  Widget _buildButton(String label,
      {Color? bgColor, Color? textColor, VoidCallback? onPressed, double fontSize = 28, Widget? customChild}) {
    final isOperator = ['+', '-', '*', '/', '='].contains(label);
    final isClear = label == 'C';

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Container(
          decoration: BoxDecoration(
            gradient: isClear
                ? LinearGradient(
                    colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : isOperator
                    ? LinearGradient(
                        colors: [Color(0xFFF97316), Color(0xFFEA580C)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : LinearGradient(
                        colors: [Color(0xFF404040), Color(0xFF262626)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed ?? () => _onButtonPressed(label),
              borderRadius: BorderRadius.circular(24),
              child: Center(
                child: customChild ?? Text(
                  label,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1F2937),
              Color(0xFF111827),
            ],
          ),
        ),
        child: Column(
          children: [
            // Header with title
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Calculator',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                  ),
                  const SizedBox(height: 8),
                  
                ],
              ),
            ),
            // Display area
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2D3748), Color(0xFF1A202C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF6366F1).withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _display,
                    style: const TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Buttons area
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    // Row 1: C, Backspace, /, *
                    SizedBox(
                      height: 85,
                      child: Row(
                        children: [
                          _buildButton('C',
                              onPressed: () => _onButtonPressed('C')),
                          _buildButton('',
                              onPressed: _backspace,
                              customChild: const Icon(Icons.backspace, color: Colors.white, size: 28)),
                          _buildButton('/'),
                          _buildButton('*'),
                        ],
                      ),
                    ),
                    // Row 2: 7, 8, 9, -
                    SizedBox(
                      height: 85,
                      child: Row(
                        children: [
                          _buildButton('7'),
                          _buildButton('8'),
                          _buildButton('9'),
                          _buildButton('-'),
                        ],
                      ),
                    ),
                    // Row 3: 4, 5, 6, +
                    SizedBox(
                      height: 85,
                      child: Row(
                        children: [
                          _buildButton('4'),
                          _buildButton('5'),
                          _buildButton('6'),
                          _buildButton('+'),
                        ],
                      ),
                    ),
                    // Row 4: 1, 2, 3, =
                    SizedBox(
                      height: 85,
                      child: Row(
                        children: [
                          _buildButton('1'),
                          _buildButton('2'),
                          _buildButton('3'),
                          _buildButton('=',
                              onPressed: () => _onButtonPressed('=')),
                        ],
                      ),
                    ),
                    // Row 5: 0, .
                    SizedBox(
                      height: 85,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Color(0xFF404040), Color(0xFF262626)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () => _onButtonPressed('0'),
                                    borderRadius: BorderRadius.circular(24),
                                    child: const Center(
                                      child: Text(
                                        '0',
                                        style: TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: _buildButton('.',
                                fontSize: 36),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
