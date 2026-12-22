import 'package:material_ui/material_ui.dart';
import 'package:classwork3/pages/dashboard_classwork3.dart';
import 'package:classwork3/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classwork 3',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DashboardClasswork3(),
    );
  }
}
