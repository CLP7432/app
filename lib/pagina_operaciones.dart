import 'package:flutter/material.dart';

class PaginaOperaciones extends StatefulWidget {
  const PaginaOperaciones({super.key});

  @override
  State<PaginaOperaciones> createState() => _PaginaOperacionesState();
}

class _PaginaOperacionesState extends State<PaginaOperaciones> {
  String _output = "0";
  String _expression = "";
  String _operand = "";
  double num1 = 0;
  double num2 = 0;
  String _pressedKeys = "";

  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "C") {
        _output = "0";
        _expression = "";
        _pressedKeys = "";
        num1 = 0;
        num2 = 0;
        _operand = "";
      } else if (buttonText == "+/-") {
        if (_output != "0" && _output != "Error") {
          _output = _output.startsWith("-")
              ? _output.substring(1)
              : "-$_output";
        }
      } else if (buttonText == "%") {
        double value = double.tryParse(_output) ?? 0;
        _output = (value / 100).toString();
      } else if (buttonText == ".") {
        if (!_output.contains(".")) {
          _output += ".";
        }
      } else if (buttonText == "+" ||
          buttonText == "-" ||
          buttonText == "×" ||
          buttonText == "÷") {
        // Guardar primer número y operador
        num1 = double.tryParse(_output) ?? 0;
        _operand = buttonText;
        _expression = "$_output $buttonText";
        _output = "0";
      } else if (buttonText == "=") {
        // Guardar segundo número
        num2 = double.tryParse(_output) ?? 0;
        double result = 0;

        switch (_operand) {
          case "+":
            result = num1 + num2;
            break;
          case "-":
            result = num1 - num2;
            break;
          case "×":
            result = num1 * num2;
            break;
          case "÷":
            if (num2 != 0) {
              result = num1 / num2;
            } else {
              _output = "Error";
              _expression = "$num1 ÷ $num2 =";
              return;
            }
            break;
        }

        _output = result.toString();
        _expression = "$num1 $_operand $num2 =";
        _operand = "";
      } else {
        // Números
        _output = (_output == "0") ? buttonText : _output + buttonText;
      }
      // Registrar tecla presionada
      _pressedKeys += buttonText;
    });
  }

  Widget buildButton(String text,
      {Color bgColor = const Color(0xFF1B4A5A),
        Color txtColor = Colors.white,
        int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        margin: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => buttonPressed(text),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(22),
            backgroundColor: bgColor,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 22, color: txtColor),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D3B4C),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1B4A5A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              "AI4. Operaciones básicas",
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ),
          // Pantalla de teclas presionadas
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Text(
              _pressedKeys,
              style: const TextStyle(fontSize: 22, color: Colors.amberAccent),
              textAlign: TextAlign.left,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Pantalla de resultado
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: const TextStyle(fontSize: 26, color: Colors.white70),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _output,
                    style: const TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          // Botones
          Column(
            children: [
              Row(
                children: [
                  buildButton("C", bgColor: Colors.red),
                  buildButton("+/-"),
                  buildButton("%"),
                  buildButton("÷", bgColor: Colors.teal),
                ],
              ),
              Row(
                children: [
                  buildButton("7"),
                  buildButton("8"),
                  buildButton("9"),
                  buildButton("×", bgColor: Colors.teal),
                ],
              ),
              Row(
                children: [
                  buildButton("4"),
                  buildButton("5"),
                  buildButton("6"),
                  buildButton("-", bgColor: Colors.teal),
                ],
              ),
              Row(
                children: [
                  buildButton("1"),
                  buildButton("2"),
                  buildButton("3"),
                  buildButton("+", bgColor: Colors.teal),
                ],
              ),
              Row(
                children: [
                  buildButton("0", flex: 2),
                  buildButton("."),
                  buildButton("=", bgColor: Colors.orange),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}