import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('writeOf', () {
    test('Writes "d\'" before a vowel sound only', () {
      expect(writeOf('Marie'), 'de Marie');
      expect(writeOf('Alice'), 'd\'Alice');
      expect(writeOf('Émile'), 'd\'Émile');
      expect(writeOf('Hugo'), 'd\'Hugo');
      expect(writeOf('Yves'), 'd\'Yves');
      expect(writeOf('Yann'), 'de Yann');
    });
  });

  group('writeNames', () {
    test('Lists up to three names', () {
      expect(writeNames([]), '');
      expect(writeNames(['Marie']), 'Marie');
      expect(writeNames(['Marie', 'Paul']), 'Marie et Paul');
      expect(writeNames(['Marie', 'Paul', 'Léa']), 'Marie, Paul et Léa');
    });

    test('Counts the other ones', () {
      expect(
        writeNames(['Marie', 'Paul', 'Léa', 'Tom']),
        'Marie, Paul, Léa et 1 autre',
      );
      expect(
        writeNames(['Marie', 'Paul', 'Léa', 'Tom', 'Zoé']),
        'Marie, Paul, Léa et 2 autres',
      );
    });
  });

  test('Never lets a quote alone on a line', () {
    expect(quote('Vélo'), '« Vélo »');
  });

  test('Writes a capital letter at the beginning, if there is one', () {
    expect(capitalize('vélo électrique'), 'Vélo électrique');
    expect(capitalize(''), '');
  });
}
