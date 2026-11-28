import 'package:flutter_test/flutter_test.dart';
import 'package:ppm_sesi6/main.dart';

void main() {
  testWidgets('NusaInfo renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const NusaInfoApp());
    expect(find.text('NusaInfo'), findsOneWidget);
  });
}