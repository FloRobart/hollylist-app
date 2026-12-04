/* Beyond this number, a list of names would be too long to read at a glance */
const int _maxNames = 3;

final RegExp _vowelSoundPattern = RegExp(
  r'^([aeiouhàâäéèêëîïôöùûüœæ]|y[^aeiouéè])',
  caseSensitive: false,
);

/// Writes "de" before a name, or "d'" before a vowel sound: "de Marie", "d'Alice", "d'Hugo".
String writeOf(String name) {
  return _vowelSoundPattern.hasMatch(name) ? 'd\'$name' : 'de $name';
}

/// Lists names, such as "Marie, Paul et Léa" or "Marie, Paul, Léa et 2 autres".
String writeNames(List<String> names) {
  if (names.isEmpty) return '';

  final othersCount = names.length - _maxNames;
  final items = othersCount > 0
      ? [
          ...names.take(_maxNames),
          '$othersCount ${othersCount > 1 ? 'autres' : 'autre'}',
        ]
      : names;
  if (items.length == 1) return items.single;

  return '${items.sublist(0, items.length - 1).join(', ')} et ${items.last}';
}

/// Writes a text between French quotes. Its spaces never let a quote alone on a line.
String quote(String text) => '«\u00a0$text\u00a0»';

/// Writes a text with a capital letter at its beginning.
String capitalize(String text) {
  if (text.isEmpty) return text;

  return text[0].toUpperCase() + text.substring(1);
}
