import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:joabe_portfolio/main.dart';

void main() {
  testWidgets('Portfolio renders hero title', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const JoabePortfolio());
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('Joabe Granvile'), findsOneWidget);
    expect(find.text('jg.dev'), findsOneWidget);

    // Unmount the tree so the terminal loop cancels its timers.
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });
}
