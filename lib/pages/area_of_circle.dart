import 'package:material_ui/material_ui.dart';

class AreaOfCircle extends StatefulWidget {
  const AreaOfCircle({super.key});

  @override
  State<AreaOfCircle> createState() => _AreaOfCircleState();
}

class _AreaOfCircleState extends State<AreaOfCircle> {
  final _radiusController = TextEditingController();
  String _result = '';

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  void _calculate() {
    final radius = double.tryParse(_radiusController.text);

    setState(() {
      if (radius == null) {
        _result = 'Please enter a valid radius';
      } else {
        final area = 3.14159 * radius * radius;
        _result = 'Area = ${area.toStringAsFixed(2)}';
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
            controller: _radiusController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Radius',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Calculate Area'),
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
