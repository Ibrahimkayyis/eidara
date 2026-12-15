import 'package:eidara/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('App renders with Nike design theme tokens', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.text('EIDARA'), findsOneWidget);
    expect(find.text('Start Workout'), findsOneWidget);

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.colorScheme.primary, const Color(0xFF111111));
    expect(materialApp.theme?.scaffoldBackgroundColor, const Color(0xFFFFFFFF));
  });
}
