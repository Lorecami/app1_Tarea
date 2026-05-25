import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  String input = '';
  String output = '0';

  final Color fondo = const Color(0xFFFCE4EC);
  final Color rosadoPastel = const Color(0xFFF8BBD0);
  final Color lila = const Color(0xFFD1C4E9);
  final Color morado = const Color(0xFF9575CD);
  final Color moradoOscuro = const Color(0xFF7E57C2);

  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        input = '';
        output = '0';
      } else if (value == '⌫') {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else if (value == '=') {
        try {
          String expression =
              input.replaceAll('×', '*').replaceAll('÷', '/');

          Parser p = Parser();
          Expression exp = p.parse(expression);
          ContextModel cm = ContextModel();

          double eval = exp.evaluate(EvaluationType.REAL, cm);

          output = eval.toStringAsFixed(
            eval.truncateToDouble() == eval ? 0 : 2,
          );
        } catch (e) {
          output = 'Error';
        }
      } else {
        input += value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<String> buttons = [
      'C', '⌫', '÷', '×',
      '7', '8', '9', '-',
      '4', '5', '6', '+',
      '1', '2', '3', '=',
      '0', '.', '00',
    ];

    return Scaffold(
      backgroundColor: fondo,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: moradoOscuro,

        title: const Text(
          'Calculadora',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: Center(
        child: Container(
          width: 360,
          height: 650,

          margin: const EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),

            boxShadow: [
              BoxShadow(
                color: Colors.purple.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),

          child: Column(
            children: [

              /// PANTALLA
              Expanded(
                flex: 2,

                child: Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(25),

                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        rosadoPastel,
                        lila,
                      ],
                    ),

                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(35),
                      topRight: Radius.circular(35),
                    ),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,

                    children: [

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,

                        child: Text(
                          input,

                          style: const TextStyle(
                            fontSize: 28,
                            color: Colors.white70,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,

                        child: Text(
                          output,

                          style: const TextStyle(
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// BOTONES
              Expanded(
                flex: 5,

                child: Padding(
                  padding: const EdgeInsets.all(15),

                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),

                    itemCount: buttons.length,

                    itemBuilder: (context, index) {
                      final label = buttons[index];

                      bool isOperator = [
                        '÷',
                        '×',
                        '-',
                        '+',
                        '=',
                      ].contains(label);

                      bool isAction =
                          label == 'C' || label == '⌫';

                      Color buttonColor;

                      if (isOperator) {
                        buttonColor = morado;
                      } else if (isAction) {
                        buttonColor = rosadoPastel;
                      } else {
                        buttonColor = lila.withOpacity(0.5);
                      }

                      return ElevatedButton(
                        onPressed: () => buttonPressed(label),

                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,

                          elevation: 4,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),

                        child: Text(
                          label,

                          style: TextStyle(
                            fontSize: label == '=' ? 32 : 26,
                            fontWeight: FontWeight.bold,

                            color: isOperator
                                ? Colors.white
                                : moradoOscuro,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}