import 'package:flutter_test/flutter_test.dart';
import 'package:classwork3/app.dart';

void main() {
  testWidgets('App opens on the Area of Circle screen', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('Area of Circle'), findsOneWidget);
  });
}
