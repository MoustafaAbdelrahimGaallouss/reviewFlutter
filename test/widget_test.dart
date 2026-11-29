import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:projecrt1/main.dart';

void main() {
  testWidgets('the zeker counter increments and resets from the screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // فتح الذكر يبدأ والعداد على صفر.
    await tester.tap(find.text('سُبْحَانَ اللَّهِ').first);
    await tester.pumpAndSettle();
    expect(find.text('0'), findsOneWidget);

    // الضغط على مساحة الشاشة يزيد العداد.
    await tester.tapAt(const Offset(10, 100));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    await tester.tapAt(const Offset(10, 100));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    // الضغط على بطاقة الذكر يصفر العداد.
    await tester.tap(find.text('سُبْحَانَ اللَّهِ').last);
    await tester.pump();
    expect(find.text('0'), findsOneWidget);

    // زر الإعادة يصفر العداد أيضًا.
    await tester.tapAt(const Offset(10, 100));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.replay_sharp));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
  });
}
