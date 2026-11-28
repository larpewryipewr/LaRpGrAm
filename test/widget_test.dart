import 'package:flutter_test/flutter_test.dart';
import 'package:larpgram/main.dart';

void main() {
  testWidgets('renders the LARPgram demo shell', (tester) async {
    await tester.pumpWidget(const LarpgramApp());

    expect(find.text('LARPgram'), findsOneWidget);
    expect(find.text('Your conversations'), findsOneWidget);
    expect(find.text('Chats'), findsOneWidget);
  });
}
