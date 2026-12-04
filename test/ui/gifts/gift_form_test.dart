import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/gifts/upsert/gift_upsert.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../test_data.dart';

GiftUpsert? _result;

final _userData = buildUserData(
  peoples: [
    buildPeople(id: 1, firstName: 'Marie'),
    buildPeople(id: 2, firstName: 'Paul'),
  ],
  events: [
    buildChristmas(peopleIds: [1]),
  ],
);

/// Opens the form in a sheet, as the application does.
Future<void> openForm(WidgetTester tester, {Gift? gift}) async {
  _result = null;
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('fr', 'FR'),
      supportedLocales: const [Locale('fr', 'FR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async => _result = await showFormSheet<GiftUpsert>(
            context,
            GiftForm(userData: _userData, initialGift: gift),
          ),
          child: const Text('Ouvrir'),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Ouvrir'));
  await tester.pumpAndSettle();
}

Future<void> submit(WidgetTester tester) async {
  await tester.tap(find.text('Enregistrer'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await AppConfig.load();
    await initializeDateFormatting('fr_FR');
    Intl.defaultLocale = 'fr_FR';
  });

  group('GiftForm', () {
    testWidgets('Notes an idea with its name only', (tester) async {
      await openForm(tester);

      await tester.enterText(find.byType(TextFormField).first, 'Un vélo');
      await submit(tester);

      expect(_result, GiftUpsert.idea(name: 'Un vélo', peopleId: 1));
    });

    testWidgets('Refuses a gift without name', (tester) async {
      await openForm(tester);

      await submit(tester);

      expect(_result, isNull);
      expect(find.text('Ce champ est obligatoire'), findsOneWidget);
    });

    testWidgets('Chooses the next date of an event with one tap', (
      tester,
    ) async {
      await openForm(tester);

      await tester.enterText(find.byType(TextFormField).first, 'Un vélo');
      await tester.tap(find.text('Noël 2026'));
      await submit(tester);

      expect(_result?.eventId, 1);
      expect(_result?.year, 2026);
    });

    testWidgets(
      'Becomes an idea again for a person the event does not concern',
      (tester) async {
        await openForm(tester);
        await tester.enterText(find.byType(TextFormField).first, 'Un vélo');
        await tester.tap(find.text('Noël 2026'));

        await tester.tap(find.text('Marie'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Paul').last);
        await tester.pumpAndSettle();
        await submit(tester);

        expect(_result?.peopleId, 2);
        expect(_result?.eventId, isNull);
        expect(_result?.year, isNull);
      },
    );

    testWidgets('Gives the date of the day to a purchase that is done', (
      tester,
    ) async {
      await openForm(tester);
      await tester.enterText(find.byType(TextFormField).first, 'Un vélo');
      await tester.tap(find.text('Prix, lien, notes et achat'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Déjà acheté'));
      await tester.pumpAndSettle();
      await submit(tester);

      expect(_result?.isPurchased, isTrue);
      expect(
        DateUtils.isSameDay(_result?.purchaseDate, DateTime.now()),
        isTrue,
      );
    });

    testWidgets('Shows an existing gift as it is', (tester) async {
      final gift = buildGift(
        id: 1,
        peopleId: 1,
        eventId: 1,
        year: 2025,
        name: 'Tablier',
        price: 22,
        isPurchased: true,
        purchaseDate: DateTime(2025, 12, 10),
      );
      await openForm(tester, gift: gift);

      expect(find.text('Noël 2025'), findsOneWidget);
      await submit(tester);

      expect(_result, GiftUpsert.fromGift(gift));
    });
  });
}
