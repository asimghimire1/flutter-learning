import 'package:material_ui/material_ui.dart';
import 'package:classwork3/pages/area_of_circle.dart';
import 'package:classwork3/pages/arithmetic_operation.dart';
import 'package:classwork3/pages/simple_interest.dart';
import 'package:classwork3/pages/student_details.dart';

class DashboardClasswork3 extends StatefulWidget {
  const DashboardClasswork3({super.key});

  @override
  State<DashboardClasswork3> createState() => _DashboardClasswork3State();
}

class _DashboardClasswork3State extends State<DashboardClasswork3> {
  int _selectedIndex = 0;

  final List<Widget> lstScreens = [
    const AreaOfCircle(),
    const ArithmeticOperation(),
    const SimpleInterest(),
    const StudentDetails(),
  ];

  final List<String> lstTitles = [
    'Area of Circle',
    'Arithmetic Operation',
    'Simple Interest',
    'Student Details',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lstTitles[_selectedIndex]),
      ),
      body: lstScreens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.circle_outlined),
            label: 'Circle',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate),
            label: 'Arithmetic',
          ),
          NavigationDestination(icon: Icon(Icons.savings), label: 'SI'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Student'),
        ],
      ),
    );
  }
}
