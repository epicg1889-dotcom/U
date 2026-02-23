import 'package:flutter_test/flutter_test.dart';
import 'package:krutidev_converter/app/app.dart';

void main() {
  testWidgets('app builds', (tester) async {
    await tester.pumpWidget(const KrutiDevApp());
    expect(find.text('KrutiDev 010 Converter'), findsOneWidget);
  });
}
