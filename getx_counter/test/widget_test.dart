import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:getx_counter/main.dart';
import 'package:getx_counter/widgets/counter_display.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('الرئيسية ← العداد ← زيادة ← رجوع (يُحذف المتحكم)', (tester) async {
    await tester.pumpWidget(const GetXCounterApp());
    await tester.pumpAndSettle();

    expect(find.text('فتح شاشة العداد'), findsOneWidget);

    await tester.tap(find.text('فتح شاشة العداد'));
    await tester.pumpAndSettle();

    int shown() => tester.widget<CounterDisplay>(find.byType(CounterDisplay)).value;
    expect(shown(), 0);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();
    expect(shown(), 1);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
    await tester.pumpAndSettle();
    expect(find.text('فتح شاشة العداد'), findsOneWidget);
  });
}
