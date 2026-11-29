import 'package:flutter_test/flutter_test.dart';
import 'package:cinema_app/main.dart';

void main() {
  testWidgets('Перевірка запуску кінотеатру', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Тіні забутих предків'), findsOneWidget);
    expect(find.text('Мої квитки'), findsOneWidget);
    expect(find.text('Профіль'), findsOneWidget);
  });
}
