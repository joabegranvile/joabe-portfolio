import 'package:flutter_test/flutter_test.dart';

import 'package:joabe_portfolio/main.dart';

void main() {
  testWidgets('Portfolio renders hero title', (WidgetTester tester) async {
    await tester.pumpWidget(const JoabePortfolio());
    await tester.pumpAndSettle();

    expect(find.text('Joabe Granvile'), findsOneWidget);
    expect(find.text('jg.dev'), findsOneWidget);
  });
}
