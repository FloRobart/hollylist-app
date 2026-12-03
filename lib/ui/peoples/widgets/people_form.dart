import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/domain/models/peoples/upsert/people_upsert.dart';
import 'package:hollylist_app/ui/core/ui/forms/form_validators.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:hollylist_app/ui/core/ui/forms/tags_field.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/peoples/widgets/birth_date_field.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_events_field.dart';
import 'package:flutter/material.dart';

/// Form of a person, to create it or to change it. Gives back a [PeopleUpsert] once it is valid.
/// Only the first name is required.
class PeopleForm extends StatefulWidget {
  const PeopleForm({super.key, required this.userData, this.initialPeople});

  final UserData userData;

  /// The person to change, or null to create one.
  final People? initialPeople;

  @override
  State<PeopleForm> createState() => _PeopleFormState();
}

class _PeopleFormState extends State<PeopleForm> {
  /* A new person is usually given a gift for its birthday and for Christmas */
  static const Set<EventType> _defaultEventTypes = {
    EventType.birthday,
    EventType.christmas,
  };

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _descriptionController;
  late BirthDate _birthDate;
  late List<String> _interests;
  late List<String> _dislikes;
  late Set<int> _eventIds;

  bool get _isCreation => widget.initialPeople == null;

  @override
  void initState() {
    super.initState();
    final people = widget.initialPeople;

    _firstNameController = TextEditingController(text: people?.firstName ?? '');
    _lastNameController = TextEditingController(text: people?.lastName ?? '');
    _descriptionController = TextEditingController(
      text: people?.description ?? '',
    );
    _birthDate = BirthDate.fromDate(
      people?.dateOfBirth,
      isYearKnown: people?.isBirthYearKnown ?? false,
    );
    _interests = people?.interests ?? const [];
    _dislikes = people?.dislikes ?? const [];
    _eventIds = _findInitialEventIds(people);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Set<int> _findInitialEventIds(People? people) {
    return widget.userData.events
        .where(
          (event) => people == null
              ? _defaultEventTypes.contains(event.type)
              : event.concerns(people.id),
        )
        .map((event) => event.id)
        .toSet();
  }

  Future<void> _submit() async {
    /* A taste typed but not added yet is added when its field loses the focus */
    FocusManager.instance.primaryFocus?.unfocus();
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      PeopleUpsert(
        firstName: _firstNameController.text.trim(),
        lastName: emptyToNull(_lastNameController.text),
        dateOfBirth: _birthDate.toDate(),
        isBirthYearKnown: _birthDate.isYearKnown,
        description: emptyToNull(_descriptionController.text),
        interests: _interests,
        dislikes: _dislikes,
        eventIds: _eventIds.toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: FormSheetBody(
        title: _isCreation
            ? 'Ajouter un proche'
            : 'Modifier ${widget.initialPeople!.firstName}',
        submitButton: SubmitButton(onPressed: _submit, label: 'Enregistrer'),
        children: [
          ..._buildNameFields(),

          const SizedBox(height: 16),
          BirthDateField(
            birthDate: _birthDate,
            onChanged: (birthDate) => setState(() => _birthDate = birthDate),
          ),

          const SizedBox(height: 16),
          PeopleEventsField(
            events: widget.userData.events,
            selectedIds: _eventIds,
            onChanged: (eventIds) => setState(() => _eventIds = eventIds),
          ),

          const SizedBox(height: 16),
          TagsField(
            label: 'Aime, centres d\'intérêt',
            hint: 'Ex : cuisine, randonnée',
            icon: Icons.favorite_outline,
            tags: _interests,
            onChanged: (interests) => setState(() => _interests = interests),
          ),

          const SizedBox(height: 16),
          TagsField(
            label: 'N\'aime pas',
            hint: 'Ex : chocolat noir',
            icon: Icons.block,
            tags: _dislikes,
            onChanged: (dislikes) => setState(() => _dislikes = dislikes),
          ),

          const SizedBox(height: 16),
          TextFormField(
            controller: _descriptionController,
            textCapitalization: TextCapitalization.sentences,
            minLines: 3,
            maxLines: 8,
            maxLength: Constantes.maxPeopleDescriptionLength,
            validator: (value) => validateOptionalText(
              value,
              maxLength: Constantes.maxPeopleDescriptionLength,
            ),
            decoration: const InputDecoration(
              labelText: 'Description (facultatif)',
              hintText: 'Ex : taille M, pointure 39, adore les surprises',
              prefixIcon: Icon(Icons.notes),
              counterText: '',
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildNameFields() {
    return [
      TextFormField(
        controller: _firstNameController,
        autofocus: _isCreation,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.next,
        maxLength: Constantes.maxNameLength,
        validator: (value) =>
            validateRequiredText(value, maxLength: Constantes.maxNameLength),
        decoration: const InputDecoration(
          labelText: 'Prénom ou surnom',
          prefixIcon: Icon(Icons.person_outline),
          counterText: '',
        ),
      ),

      const SizedBox(height: 16),
      TextFormField(
        controller: _lastNameController,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.next,
        maxLength: Constantes.maxNameLength,
        validator: (value) =>
            validateOptionalText(value, maxLength: Constantes.maxNameLength),
        decoration: const InputDecoration(
          labelText: 'Nom (facultatif)',
          prefixIcon: Icon(Icons.badge_outlined),
          counterText: '',
        ),
      ),
    ];
  }
}
