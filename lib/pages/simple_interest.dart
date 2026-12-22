import 'package:material_ui/material_ui.dart';

class SimpleInterest extends StatefulWidget {
  const SimpleInterest({super.key});

  @override
  State<SimpleInterest> createState() => _SimpleInterestState();
}

class _SimpleInterestState extends State<SimpleInterest> {
  final _principalController = TextEditingController();
  final _timeController = TextEditingController();
  final _rateController = TextEditingController();
  String _result = '';

  @override
  void dispose() {
    _principalController.dispose();
    _timeController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  void _calculate() {
    final p = double.tryParse(_principalController.text);
    final t = double.tryParse(_timeController.text);
    final r = double.tryParse(_rateController.text);

    setState(() {
      if (p == null || t == null || r == null) {
        _result = 'Please fill all fields';
      } else {
        final si = (p * t * r) / 100;
        _result = 'Simple Interest = ${si.toStringAsFixed(2)}';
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
            controller: _principalController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Principal (P)',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _timeController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Time in years (T)',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _rateController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Rate % (R)',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Calculate SI'),
          ),
          const SizedBox(height: 30),
          Text(
            _result,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24),
          ),
        ],
      ),
    );
  }
}
