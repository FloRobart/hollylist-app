import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/ui/core/ui/forms/date_field.dart';
import 'package:hollylist_app/ui/core/ui/forms/form_validators.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/ui/widgets/selectable_chip.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:hollylist_app/ui/events/widgets/known_date_hint.dart';
import 'package:hollylist_app/ui/events/widgets/year_selector.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_avatar.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter/material.dart';

/// Form of a wishlist, to create it or to change it. Gives back a [WishlistUpsert] once it is valid.
/// Nothing is required: a wishlist without occasion is for the whole year.
class WishlistForm extends StatefulWidget {
  const WishlistForm({super.key, this.initialWishlist});

  /// The wishlist to change, or null to create one.
  final Wishlist? initialWishlist;

  @override
  State<WishlistForm> createState() => _WishlistFormState();
}

class _WishlistFormState extends State<WishlistForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;

  /// The type of the occasion, null for a wishlist for the whole year.
  EventType? _type;
  late int _year;
  DateTime? _date;

  bool get _isCreation => widget.initialWishlist == null;

  /// The calendar gives the date of Christmas or Easter: the user only chooses the other ones.
  bool get _isDateChosenByUser {
    final type = _type;

    return type != null && !type.isDatedByCalendar;
  }

  @override
  void initState() {
    super.initState();
    final wishlist = widget.initialWishlist;
    final occasion = wishlist?.occasion;

    _nameController = TextEditingController(text: wishlist?.name ?? '');
    _type = occasion?.type;
    _year = occasion?.year ?? getToday().year;
    _date = _isDateChosenByUser ? occasion?.date : null;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _chooseType(EventType? type) {
    setState(() {
      _type = type;
      if (!_isDateChosenByUser) _date = null;
    });
  }

  /// The date, if any, follows the year: the same day of the new year.
  void _chooseYear(int year) {
    final date = _date;

    setState(() {
      _year = year;
      _date = date == null ? null : moveToYear(date, year);
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final type = _type;
    final occasion = type == null
        ? null
        : WishlistOccasion(
            type: type,
            year: _year,
            date: _isDateChosenByUser ? _date : null,
          );

    Navigator.of(context).pop(
      WishlistUpsert(
        name: emptyToNull(_nameController.text),
        occasion: occasion,
      ),
    );
  }

  /// The name is only required when the occasion does not say what it is.
  String? _validateName(String? value) {
    const maxLength = Constantes.maxWishlistNameLength;

    return _type == EventType.other
        ? validateRequiredText(value, maxLength: maxLength)
        : validateOptionalText(value, maxLength: maxLength);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: FormSheetBody(
        title: _isCreation
            ? 'Nouvelle liste'
            : 'Modifier ${quote(widget.initialWishlist!.title)}',
        submitButton: SubmitButton(onPressed: _submit, label: 'Enregistrer'),
        children: [
          _OccasionField(selectedType: _type, onChanged: _chooseType),

          if (_type != null) ..._buildYearAndDate(context),

          const SizedBox(height: 16),
          TextFormField(
            controller: _nameController,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            maxLength: Constantes.maxWishlistNameLength,
            validator: _validateName,
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: _type == EventType.other ? 'Nom' : 'Nom (facultatif)',
              hintText: 'Ex : Crémaillère de l\'appartement',
              prefixIcon: const Icon(Icons.edit_outlined),
              counterText: '',
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildYearAndDate(BuildContext context) {
    return [
      const SizedBox(height: 16),
      Text('Quelle année ?', style: Theme.of(context).textTheme.titleSmall),
      YearSelector(year: _year, onChanged: _chooseYear),

      if (_isDateChosenByUser)
        DateField(
          label: 'Date (facultatif)',
          date: _date,
          onChanged: (date) => setState(() => _date = date),
          firstDate: DateTime(_year),
          lastDate: DateTime(_year, 12, 31),
        ),

      if (!_isDateChosenByUser) const KnownDateHint(),
    ];
  }
}

/// Field of the occasion of a wishlist: the whole year, or one chip for each type of event.
class _OccasionField extends StatelessWidget {
  const _OccasionField({required this.selectedType, required this.onChanged});

  final EventType? selectedType;
  final ValueChanged<EventType?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pour quelle occasion ?',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            SelectableChip(
              label: allYearWishlistTitle,
              icon: allYearWishlistIcon,
              isSelected: selectedType == null,
              onSelected: (_) => onChanged(null),
            ),
            for (final type in EventType.values)
              SelectableChip(
                label: type.label,
                icon: type.icon,
                isSelected: type == selectedType,
                onSelected: (_) => onChanged(type),
              ),
          ],
        ),
      ],
    );
  }
}
