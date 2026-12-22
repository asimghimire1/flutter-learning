import 'package:material_ui/material_ui.dart';

class ArithmeticOperation extends StatefulWidget {
  const ArithmeticOperation({super.key});

  @override
  State<ArithmeticOperation> createState() => _ArithmeticOperationState();
}

class _ArithmeticOperationState extends State<ArithmeticOperation> {
  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  String _result = '';

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  // sign is one of: + - x /
  void _calculate(String sign) {
    final a = double.tryParse(_firstController.text);
    final b = double.tryParse(_secondController.text);

    setState(() {
      if (a == null || b == null) {
        _result = 'Please enter both numbers';
      } else if (sign == '+') {
        _result = '$a + $b = ${a + b}';
      } else if (sign == '-') {
        _result = '$a - $b = ${a - b}';
      } else if (sign == 'x') {
        _result = '$a x $b = ${a * b}';
      } else if (b == 0) {
        _result = 'Cannot divide by 0';
      } else {
        _result = '$a / $b = ${(a / b).toStringAsFixed(2)}';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _firstController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'First Number',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _secondController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Second Number',
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => _calculate('+'),
                child: const Text('+'),
              ),
              ElevatedButton(
                onPressed: () => _calculate('-'),
                child: const Text('-'),
              ),
              ElevatedButton(
                onPressed: () => _calculate('x'),
                child: const Text('x'),
              ),
              ElevatedButton(
                onPressed: () => _calculate('/'),
                child: const Text('/'),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Text(
            _result,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
        ],
      ),
    );
  }
}
