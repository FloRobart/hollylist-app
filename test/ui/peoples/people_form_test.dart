import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/domain/models/peoples/upsert/people_upsert.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../test_data.dart';

PeopleUpsert? _result;

final _userData = buildUserData(
  peoples: [buildPeople(id: 1, firstName: 'Marie')],
  events: [
    buildChristmas(id: 1, peopleIds: [1]),
    buildBirthdays(id: 2, nextDates: {1: null}),
    buildEvent(id: 3, name: 'Soirée jeux'),
  ],
);

/// Opens the form in a sheet, as the application does.
Future<void> openForm(WidgetTester tester, {People? people}) async {
  _result = null;
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () async => _result = await showFormSheet<PeopleUpsert>(
            context,
            PeopleForm(userData: _userData, initialPeople: people),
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

/// The field with a given label.
Finder findField(String label) => find.widgetWithText(TextField, label);

void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr_FR');
    Intl.defaultLocale = 'fr_FR';
  });

  group('PeopleForm', () {
    testWidgets('Only needs a first name, without any date of birth', (
      tester,
    ) async {
      await openForm(tester);

      await tester.enterText(findField('Prénom ou surnom'), ' Paul ');
      await submit(tester);

      expect(_result?.firstName, 'Paul');
      expect(_result?.dateOfBirth, isNull);
      expect(_result?.lastName, isNull);
    });

    testWidgets('Offers the birthday and Christmas for a new person', (
      tester,
    ) async {
      await openForm(tester);

      await tester.enterText(findField('Prénom ou surnom'), 'Paul');
      await submit(tester);

      expect(_result?.eventIds, [1, 2]);
    });

    testWidgets('Lets the user choose other events', (tester) async {
      await openForm(tester);

      await tester.enterText(findField('Prénom ou surnom'), 'Paul');
      await tester.tap(find.text('Noël'));
      await tester.pump();
      await tester.tap(find.text('Soirée jeux'));
      await submit(tester);

      expect(_result?.eventIds, unorderedEquals([2, 3]));
    });

    testWidgets('Does not lose a taste that is typed but not added', (
      tester,
    ) async {
      await openForm(tester);

      await tester.enterText(findField('Prénom ou surnom'), 'Paul');
      await tester.tap(findField('Aime, centres d\'intérêt'));
      await tester.enterText(findField('Aime, centres d\'intérêt'), 'vélo');
      await submit(tester);

      expect(_result?.interests, ['Vélo']);
    });

    testWidgets('Refuses a date of birth that does not exist', (tester) async {
      await openForm(tester);
      await tester.enterText(findField('Prénom ou surnom'), 'Paul');

      await tester.tap(find.text('Jour'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('12').last);
      await tester.pumpAndSettle();
      await submit(tester);

      expect(_result, isNull);
      expect(
        find.text('Choisissez un jour et un mois qui existent'),
        findsOneWidget,
      );
    });

    testWidgets('Shows an existing person as it is', (tester) async {
      final people = buildPeople(
        id: 1,
        firstName: 'Marie',
        dateOfBirth: DateTime(2000, 12, 12),
        isBirthYearKnown: false,
      ).copyWith(interests: ['Cuisine'], description: 'Taille M');
      await openForm(tester, people: people);

      await submit(tester);

      expect(_result, PeopleUpsert.fromPeople(people, eventIds: [1, 2]));
    });
  });
}
