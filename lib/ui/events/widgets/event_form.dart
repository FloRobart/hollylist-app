import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:hollylist_app/ui/core/ui/forms/date_field.dart';
import 'package:hollylist_app/ui/core/ui/forms/form_validators.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_field.dart';
import 'package:hollylist_app/ui/events/widgets/people_chips_field.dart';
import 'package:flutter/material.dart';

/// Form of an event, to create it or to change it. Gives back an [EventUpsert] once it is valid.
class EventForm extends StatefulWidget {
  const EventForm({
    super.key,
    required this.userData,
    this.initialEvent,
    this.initialPeopleIds = const [],
  });

  final UserData userData;

  /// The event to change, or null to create one.
  final Event? initialEvent;

  /// The people concerned by a new event.
  final List<int> initialPeopleIds;

  @override
  State<EventForm> createState() => _EventFormState();
}

class _EventFormState extends State<EventForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  EventType? _type;
  DateTime? _date;
  bool _isYearly = false;
  late Set<int> _peopleIds;

  bool get _isCreation => widget.initialEvent == null;

  /// The date and the name of an event of the calendar are not chosen by the user.
  bool get _isCustom => _type != null && !_type!.isFromCalendar;

  @override
  void initState() {
    super.initState();
    final event = widget.initialEvent;

    _nameController = TextEditingController(text: event?.name ?? '');
    _descriptionController = TextEditingController(
      text: event?.description ?? '',
    );
    _type = event?.type;
    _date = event?.date;
    _isYearly = event?.isYearly ?? false;
    _peopleIds = event == null
        ? widget.initialPeopleIds.toSet()
        : event.participants.map((participant) => participant.peopleId).toSet();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _chooseType(EventType type) {
    setState(() {
      _type = type;
      _isYearly = type.isUsuallyYearly;
    });
  }

  void _submit() {
    final type = _type;
    if (!_formKey.currentState!.validate() || type == null) return;

    Navigator.of(context).pop(
      EventUpsert(
        type: type,
        name: emptyToNull(_nameController.text),
        description: emptyToNull(_descriptionController.text),
        date: _date,
        isYearly: _isYearly,
        peopleIds: _peopleIds.toList(),
      ),
    );
  }

  /// The name is only required when the type does not say what the event is.
  String? _validateName(String? value) {
    const maxLength = Constantes.maxEventNameLength;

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
            ? 'Ajouter un événement'
            : 'Modifier ${quote(widget.initialEvent!.label)}',
        submitButton: SubmitButton(
          onPressed: _type == null ? null : _submit,
          label: 'Enregistrer',
        ),
        children: [
          if (_isCreation)
            EventTypeField(
              selectedType: _type,
              existingEvents: widget.userData.events,
              onChanged: _chooseType,
            ),

          if (_isCustom) ..._buildCustomFields(),

          if (_type != null && !_isCustom) const _KnownDateHint(),

          if (_type != null) ..._buildCommonFields(context),
        ],
      ),
    );
  }

  List<Widget> _buildCustomFields() {
    return [
      const SizedBox(height: 16),
      TextFormField(
        controller: _nameController,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.next,
        maxLength: Constantes.maxEventNameLength,
        validator: _validateName,
        decoration: InputDecoration(
          labelText: _type == EventType.other ? 'Nom' : 'Nom (facultatif)',
          hintText: 'Ex : Crémaillère de Paul et Léa',
          prefixIcon: const Icon(Icons.edit_outlined),
          counterText: '',
        ),
      ),

      const SizedBox(height: 16),
      DateField(
        label: 'Date (facultatif)',
        date: _date,
        onChanged: (date) => setState(() => _date = date),
      ),

      SwitchListTile(
        value: _isYearly,
        onChanged: (isYearly) => setState(() => _isYearly = isYearly),
        title: const Text('Revient chaque année'),
        contentPadding: EdgeInsets.zero,
      ),
    ];
  }

  List<Widget> _buildCommonFields(BuildContext context) {
    return [
      const SizedBox(height: 16),
      Text('Pour qui ?', style: Theme.of(context).textTheme.titleSmall),
      const SizedBox(height: 8),
      PeopleChipsField(
        peoples: widget.userData.peoples,
        selectedIds: _peopleIds,
        onChanged: (peopleIds) => setState(() => _peopleIds = peopleIds),
      ),

      const SizedBox(height: 16),
      TextFormField(
        controller: _descriptionController,
        textCapitalization: TextCapitalization.sentences,
        minLines: 2,
        maxLines: 5,
        maxLength: Constantes.maxEventDescriptionLength,
        validator: (value) => validateOptionalText(
          value,
          maxLength: Constantes.maxEventDescriptionLength,
        ),
        decoration: const InputDecoration(
          labelText: 'Notes (facultatif)',
          hintText: 'Ex : chez eux, à partir de 19 h',
          prefixIcon: Icon(Icons.notes),
          counterText: '',
        ),
      ),
    ];
  }
}

/// Tells that the date of an event of the calendar does not have to be entered.
class _KnownDateHint extends StatelessWidget {
  const _KnownDateHint();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          Icon(
            Icons.event_available_outlined,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text('HollyList trouve la date tout seul, chaque année.'),
          ),
        ],
      ),
    );
  }
}
