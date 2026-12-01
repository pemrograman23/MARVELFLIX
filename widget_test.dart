import 'package:flutter_test/flutter_test.dart';
import 'package:marvelflix/main.dart';

void main() {
  testWidgets('MARVELFLIX berhasil ditampilkan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MarvelFlix());

    expect(find.text('MARVEL'), findsOneWidget);
  });
}