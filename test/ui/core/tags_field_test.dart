import 'package:hollylist_app/ui/core/ui/forms/tags_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Shows a field of texts, and keeps what it gives.
class _Host extends StatefulWidget {
  const _Host({required this.tags});

  final List<String> tags;

  @override
  State<_Host> createState() => _HostState();
}

class _HostState extends State<_Host> {
  late List<String> tags = widget.tags;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            TagsField(
              label: 'Aime',
              hint: 'Ex : cuisine',
              icon: Icons.favorite_outline,
              tags: tags,
              onChanged: (newTags) => setState(() => tags = newTags),
            ),
            const TextField(key: ValueKey('next field')),
          ],
        ),
      ),
    );
  }
}

List<String> readTags(WidgetTester tester) {
  return tester.state<_HostState>(find.byType(_Host)).tags;
}

void main() {
  group('TagsField', () {
    testWidgets('Adds a text with the key "Enter"', (tester) async {
      await tester.pumpWidget(const _Host(tags: []));

      await tester.enterText(find.byType(TextField).first, ' vélo ');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(readTags(tester), ['Vélo']);
    });

    testWidgets('Adds several texts separated by commas, each once', (
      tester,
    ) async {
      await tester.pumpWidget(const _Host(tags: ['Vélo']));

      await tester.enterText(
        find.byType(TextField).first,
        'cuisine, vélo, , lecture,',
      );
      await tester.pump();

      expect(readTags(tester), ['Vélo', 'Cuisine', 'Lecture']);
    });

    testWidgets(
      'Does not lose a typed text when the user goes to the next field',
      (tester) async {
        await tester.pumpWidget(const _Host(tags: []));

        await tester.tap(find.byType(TextField).first);
        await tester.enterText(find.byType(TextField).first, 'Vélo');
        await tester.tap(find.byKey(const ValueKey('next field')));
        await tester.pump();

        expect(readTags(tester), ['Vélo']);
      },
    );

    testWidgets('Removes a text with its cross', (tester) async {
      await tester.pumpWidget(const _Host(tags: ['Vélo', 'Cuisine']));

      await tester.tap(find.byTooltip('Retirer «\u00a0Vélo\u00a0»').first);
      await tester.pumpAndSettle();

      expect(readTags(tester), ['Cuisine']);
    });
  });
}
