import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/snackbar/app_snackbar.dart';

void main() {
  Future<BuildContext> pumpPage(WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Text('Page'))),
    );
    return tester.element(find.text('Page'));
  }

  testWidgets('shows at the top and hides by itself', (tester) async {
    final context = await pumpPage(tester);
    AppSnackbar.of(context).success('Saved');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    expect(tester.getCenter(find.text('Saved')).dy, lessThan(120));

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('a new message replaces the old one', (tester) async {
    final context = await pumpPage(tester);
    final snackbar = AppSnackbar.of(context)..info('First');
    await tester.pump(const Duration(milliseconds: 300));
    snackbar.error('Second');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);

    await tester.tap(find.text('Second'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('Second'), findsNothing);
  });

  testWidgets('survives the page that asked for it', (tester) async {
    final page = await pumpPage(tester);
    Navigator.of(page).push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(body: Text('Order')),
      ),
    );
    await tester.pumpAndSettle();
    final snackbar = AppSnackbar.of(tester.element(find.text('Order')));
    Navigator.of(page).pop();
    await tester.pumpAndSettle();
    snackbar.success('Deleted');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1300));
    expect(find.text('Deleted'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
