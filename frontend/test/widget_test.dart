import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:study_group_app/app.dart';

void main() {
  testWidgets('huonyesha ukurasa wa kuingia na kukagua fomu', (tester) async {
    await tester.pumpWidget(const StudyGroupApp());
    expect(find.text('Ingia kwenye akaunti'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Ingia'));
    await tester.pump();
    expect(find.text('Weka barua pepe sahihi'), findsOneWidget);
  });
}
