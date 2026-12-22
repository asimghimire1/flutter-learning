import 'package:material_ui/material_ui.dart';

class StudentDetails extends StatefulWidget {
  const StudentDetails({super.key});

  @override
  State<StudentDetails> createState() => _StudentDetailsState();
}

class _StudentDetailsState extends State<StudentDetails> {
  final _nameController = TextEditingController();
  final _rollController = TextEditingController();
  final _addressController = TextEditingController();

  String _name = '';
  String _roll = '';
  String _address = '';

  @override
  void dispose() {
    _nameController.dispose();
    _rollController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _showDetails() {
    setState(() {
      _name = _nameController.text;
      _roll = _rollController.text;
      _address = _addressController.text;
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
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _rollController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Roll No',
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _addressController,
            decoration: const InputDecoration(
              labelText: 'Address',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _showDetails,
            child: const Text('Show Details'),
          ),
          const SizedBox(height: 30),
          if (_name.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Name: $_name', style: const TextStyle(fontSize: 20)),
                    Text(
                      'Roll No: $_roll',
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      'Address: $_address',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
