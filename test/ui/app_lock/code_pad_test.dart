import 'package:hollylist_app/ui/app_lock/widgets/code_pad.dart';
import 'package:hollylist_app/ui/app_lock/widgets/new_code_pad.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpPad(WidgetTester tester, Widget pad) {
  return tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: SingleChildScrollView(child: pad)),
    ),
  );
}

Future<void> tapDigits(WidgetTester tester, String digits) async {
  for (final digit in digits.split('')) {
    await tester.tap(find.text(digit));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  group('CodePad', () {
    testWidgets('Gives the code after its last digit, without any button', (
      tester,
    ) async {
      final codes = <String>[];
      await pumpPad(
        tester,
        CodePad(
          instruction: 'Tapez votre code',
          onCompleted: (code) async => codes.add(code),
        ),
      );

      await tapDigits(tester, '482');
      expect(codes, isEmpty);

      await tapDigits(tester, '1');
      expect(codes, ['4821']);
    });

    testWidgets('Can be corrected before the last digit', (tester) async {
      final codes = <String>[];
      await pumpPad(
        tester,
        CodePad(
          instruction: 'Tapez votre code',
          onCompleted: (code) async => codes.add(code),
        ),
      );

      await tapDigits(tester, '489');
      await tester.tap(find.byIcon(Icons.backspace_outlined));
      await tapDigits(tester, '21');

      expect(codes, ['4821']);
    });

    testWidgets(
      'Can be typed with a French keyboard, from the place of the keys',
      (tester) async {
        final codes = <String>[];
        await pumpPad(
          tester,
          CodePad(
            instruction: 'Tapez votre code',
            onCompleted: (code) async => codes.add(code),
          ),
        );
        await tester.pump();

        /* Whatever this key writes: without the shift key, it is not "4" on a French keyboard */
        await tester.sendKeyEvent(
          LogicalKeyboardKey.keyE,
          physicalKey: PhysicalKeyboardKey.digit4,
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.numpad8);
        await tester.sendKeyEvent(LogicalKeyboardKey.digit2);
        await tester.sendKeyEvent(LogicalKeyboardKey.digit1);
        await tester.pumpAndSettle();

        expect(codes, ['4821']);
      },
    );

    testWidgets('Never shows the digits that are typed', (tester) async {
      await pumpPad(
        tester,
        CodePad(instruction: 'Tapez votre code', onCompleted: (_) async {}),
      );

      await tapDigits(tester, '77');

      /* Only the one of the button */
      expect(find.text('7'), findsOneWidget);
    });
  });

  group('NewCodePad', () {
    testWidgets('Asks for the code twice', (tester) async {
      final codes = <String>[];
      await pumpPad(
        tester,
        NewCodePad(
          onChosen: (code) async {
            codes.add(code);
            return null;
          },
        ),
      );

      await tapDigits(tester, '4821');
      expect(find.text('Tapez-le une deuxième fois'), findsOneWidget);
      expect(codes, isEmpty);

      await tapDigits(tester, '4821');
      expect(codes, ['4821']);
    });

    testWidgets('Starts again when the two codes are different', (
      tester,
    ) async {
      final codes = <String>[];
      await pumpPad(
        tester,
        NewCodePad(
          onChosen: (code) async {
            codes.add(code);
            return null;
          },
        ),
      );

      await tapDigits(tester, '4821');
      await tapDigits(tester, '4822');

      expect(codes, isEmpty);
      expect(
        find.text('Les deux codes sont différents. Recommencez.'),
        findsOneWidget,
      );
      expect(find.text('Tapez un code à 4 chiffres'), findsOneWidget);
    });
  });
}
