import 'package:flutter/material.dart';

class CounterScreenValueNotifier extends StatefulWidget {
  const CounterScreenValueNotifier({super.key});

  @override
  State<CounterScreenValueNotifier> createState() => _CounterScreenValueNotifierState();
}

class _CounterScreenValueNotifierState extends State<CounterScreenValueNotifier> {
  final ValueNotifier<int> _counter = ValueNotifier<int>(0);
  final ValueNotifier<String> _message = ValueNotifier<String>('Toque no botão para alterar o contador');
  Color _counterColor = Colors.blue;

  void _incrementCounter() {
    _counter.value++;
    _updateMessage();
    _updateColor();
  }

  void _decrementCounter() {
    _counter.value--;
    _updateMessage();
    _updateColor();
  }

  void _resetCounter() {
    _counter.value = 0;
    _message.value = 'Contador reiniciado';
    _counterColor = Colors.blue;
  }

  void _updateMessage() {
    if (_counter.value == 0) {
      _message.value = 'Contador zerado';
    } else if (_counter.value > 0) {
      _message.value = 'Contador positivo ${_counter.value}';
    } else {
      _message.value = 'Contador negativo ${_counter.value}';
    }
  }

  void _updateColor() {
    if (_counter.value > 0) {
      _counterColor = Colors.green;
    } else if (_counter.value < 0) {
      _counterColor = Colors.red;
    } else {
      _counterColor = Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contador Interativo"),
        backgroundColor: const Color.fromARGB(255, 186, 186, 186),
      ),
      body: Container(
        color: const Color(0xFFF2F2F2), // cinza claro
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ValueListenableBuilder<int>(
                  valueListenable: _counter,
                  builder: (context, value, _) {
                    return Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _counterColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: _counterColor, width: 2),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            "Valor do Contador:",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "$value",
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: _counterColor,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                ValueListenableBuilder<String>(
                  valueListenable: _message,
                  builder: (context, value, _) {
                    return Text(
                      value,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                      ),
                      textAlign: TextAlign.center,
                    );
                  },
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _decrementCounter,
                      icon: const Icon(Icons.remove_circle_outline, color: Colors.white),
                      label: const Text("Diminuir"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _resetCounter,
                      icon: const Icon(Icons.restart_alt, color: Colors.white),
                      label: const Text("Resetar"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _incrementCounter,
                      icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                      label: const Text("Acrescentar"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}