import 'package:hollylist_app/config/constantes.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// A date of birth being entered, possibly without its year.
@immutable
class BirthDate {
  const BirthDate({this.day, this.month, this.year});

  factory BirthDate.fromDate(DateTime? date, {required bool isYearKnown}) {
    return BirthDate(
      day: date?.day,
      month: date?.month,
      year: isYearKnown ? date?.year : null,
    );
  }

  /* Any leap year: the 29th of February must exist */
  static const int _placeholderYear = 2000;

  final int? day;
  final int? month;
  final int? year;

  bool get isEmpty => day == null && month == null && year == null;

  bool get isYearKnown => year != null;

  /// The date, or null without a day and a month that exist together.
  DateTime? toDate() {
    if (day == null || month == null) return null;

    final date = DateTime(year ?? _placeholderYear, month!, day!);
    return date.month == month ? date : null;
  }
}

/// Field of an optional date of birth: three lists, faster than a calendar for a date far in the
/// past. The year can be left out: a birthday is often known without it.
class BirthDateField extends StatelessWidget {
  const BirthDateField({
    super.key,
    required this.birthDate,
    required this.onChanged,
  });

  final BirthDate birthDate;
  final ValueChanged<BirthDate> onChanged;

  /// A date that is entered must exist, and not be in the future.
  String? _validate(BirthDate? _) {
    if (birthDate.isEmpty) return null;

    final date = birthDate.toDate();
    if (date == null) return 'Choisissez un jour et un mois qui existent';
    if (date.isAfter(DateTime.now())) return 'Cette date est dans le futur';

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FormField<BirthDate>(
      validator: _validate,
      builder: (fieldState) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BirthDateTitle(
            isEmpty: birthDate.isEmpty,
            onClear: () => onChanged(const BirthDate()),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(flex: 4, child: _buildDayField()),
              const SizedBox(width: 8),
              Expanded(flex: 7, child: _buildMonthField()),
              const SizedBox(width: 8),
              Expanded(flex: 5, child: _buildYearField()),
            ],
          ),
          const _BirthDateHint(),
          if (fieldState.hasError) _BirthDateError(fieldState.errorText!),
        ],
      ),
    );
  }

  Widget _buildDayField() {
    return _BirthDatePart(
      label: 'Jour',
      value: birthDate.day,
      values: [for (var day = 1; day <= 31; day++) day],
      write: (day) => '$day',
      onChanged: (day) => onChanged(
        BirthDate(day: day, month: birthDate.month, year: birthDate.year),
      ),
    );
  }

  Widget _buildMonthField() {
    return _BirthDatePart(
      label: 'Mois',
      value: birthDate.month,
      values: [for (var month = 1; month <= 12; month++) month],
      write: (month) => DateFormat.MMMM().format(DateTime(2000, month)),
      onChanged: (month) => onChanged(
        BirthDate(day: birthDate.day, month: month, year: birthDate.year),
      ),
    );
  }

  Widget _buildYearField() {
    final currentYear = DateTime.now().year;

    return _BirthDatePart(
      label: 'Année',
      value: birthDate.year,
      values: [
        for (
          var year = currentYear;
          year >= Constantes.oldestYearOfBirth;
          year--
        )
          year,
      ],
      write: (year) => '$year',
      onChanged: (year) => onChanged(
        BirthDate(day: birthDate.day, month: birthDate.month, year: year),
      ),
    );
  }
}

/// The title of the field, with a button that empties it.
class _BirthDateTitle extends StatelessWidget {
  const _BirthDateTitle({required this.isEmpty, required this.onClear});

  final bool isEmpty;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Date de naissance (facultatif)',
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
        if (!isEmpty)
          TextButton(onPressed: onClear, child: const Text('Effacer')),
      ],
    );
  }
}

/// The day, the month or the year.
class _BirthDatePart extends StatelessWidget {
  const _BirthDatePart({
    required this.label,
    required this.value,
    required this.values,
    required this.write,
    required this.onChanged,
  });

  final String label;
  final int? value;
  final List<int> values;
  final String Function(int value) write;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int?>(
      /* Built again when the value changes from outside, when the date is emptied */
      key: ValueKey(value),
      initialValue: value,
      isExpanded: true,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        contentPadding: const EdgeInsets.fromLTRB(10, 16, 4, 16),
      ),
      items: [
        const DropdownMenuItem<int?>(child: Text('-')),
        for (final choice in values)
          DropdownMenuItem<int?>(value: choice, child: Text(write(choice))),
      ],
    );
  }
}

/// Tells that a date without its year is already useful.
class _BirthDateHint extends StatelessWidget {
  const _BirthDateHint();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 4),
      child: Text(
        'Vous ne connaissez pas l\'année ? Laissez-la vide.',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Why the date is refused.
class _BirthDateError extends StatelessWidget {
  const _BirthDateError(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 12),
      child: Text(
        message,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.error,
        ),
      ),
    );
  }
}
