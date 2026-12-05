import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/gifts/upsert/gift_upsert.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/forms/form_validators.dart';
import 'package:hollylist_app/ui/core/ui/forms/price_field.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/widgets/event_form.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_occasion_field.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_purchase_fields.dart';
import 'package:flutter/material.dart';

/// Form of a gift, to create it or to change it. Gives back a [GiftUpsert] once it is valid.
/// The essential comes first: what, for whom and for which occasion. The rest can be unfolded.
/// An occasion that does not exist yet can be created without leaving the form.
class GiftForm extends StatefulWidget {
  const GiftForm({
    super.key,
    required this.userData,
    required this.createEvent,
    this.initialGift,
    this.initialPeopleId,
    this.initialOccasion = GiftOccasion.idea,
  });

  final UserData userData;

  /// Creates an event on the server, and gives it back. Throws if the server refuses it.
  final Future<Event> Function(EventUpsert eventUpsert) createEvent;

  /// The gift to change, or null to create one.
  final Gift? initialGift;

  /// The person of a new gift, or null to let the user choose it.
  final int? initialPeopleId;

  /// The occasion of a new gift.
  final GiftOccasion initialOccasion;

  @override
  State<GiftForm> createState() => _GiftFormState();
}

class _GiftFormState extends State<GiftForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _linkController;
  late final TextEditingController _descriptionController;
  late int _peopleId;
  late GiftOccasion _occasion;
  late GiftPurchase _purchase;

  /// The data of the user, with the events created from this form.
  late UserData _userData;
  bool _isAddingEvent = false;
  String? _addEventError;

  bool get _isCreation => widget.initialGift == null;

  @override
  void initState() {
    super.initState();
    final gift = widget.initialGift;
    _userData = widget.userData;

    _nameController = TextEditingController(text: gift?.name ?? '');
    _priceController = TextEditingController(
      text: formatPriceForField(gift?.price ?? 0),
    );
    _linkController = TextEditingController(text: gift?.link ?? '');
    _descriptionController = TextEditingController(
      text: gift?.description ?? '',
    );
    _peopleId =
        gift?.peopleId ?? widget.initialPeopleId ?? _userData.peoples.first.id;
    _occasion = gift == null
        ? widget.initialOccasion
        : GiftOccasion.ofGift(gift, _userData);
    _purchase = (
      isPurchased: gift?.isPurchased ?? false,
      date: gift?.purchaseDate,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _linkController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Another person may not be concerned by the chosen event: the gift is then an idea again.
  void _choosePeople(int peopleId) {
    final isOccasionKept = _occasion.event?.concerns(peopleId) ?? true;

    setState(() {
      _peopleId = peopleId;
      _occasion = isOccasionKept ? _occasion : GiftOccasion.idea;
    });
  }

  void _chooseOccasion(GiftOccasion occasion) {
    setState(() {
      _occasion = occasion;
      _addEventError = null;
    });
  }

  /// Opens the form of a new event for the person of the gift, creates the event, then chooses
  /// it. The gift form stays open meanwhile, so a failure is told in it.
  Future<void> _addEvent() async {
    final eventUpsert = await showFormSheet<EventUpsert>(
      context,
      EventForm(userData: _userData, initialPeopleIds: [_peopleId]),
    );
    if (eventUpsert == null || !mounted) return;

    setState(() {
      _isAddingEvent = true;
      _addEventError = null;
    });

    try {
      final createdEvent = await widget.createEvent(eventUpsert);
      if (!mounted) return;

      setState(() {
        _isAddingEvent = false;
        _userData = _userData.withEvent(createdEvent);
        _occasion = GiftOccasion.nextOf(createdEvent, _peopleId);
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isAddingEvent = false;
        _addEventError = describeError(error);
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      GiftUpsert(
        name: _nameController.text.trim(),
        description: emptyToNull(_descriptionController.text),
        year: _occasion.year,
        price: parsePrice(_priceController.text) ?? 0,
        link: emptyToNull(_linkController.text),
        isPurchased: _purchase.isPurchased,
        purchaseDate: _purchase.date,
        peopleId: _peopleId,
        eventId: _occasion.event?.id,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: FormSheetBody(
        title: _isCreation
            ? 'Ajouter un cadeau ou une idée'
            : 'Modifier le cadeau',
        submitButton: SubmitButton(onPressed: _submit, label: 'Enregistrer'),
        children: [
          TextFormField(
            controller: _nameController,
            autofocus: _isCreation,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            maxLength: Constantes.maxGiftNameLength,
            validator: (value) => validateRequiredText(
              value,
              maxLength: Constantes.maxGiftNameLength,
            ),
            decoration: const InputDecoration(
              labelText: 'Quoi ?',
              hintText: 'Ex : un puzzle de 1000 pièces',
              prefixIcon: Icon(Icons.card_giftcard),
              counterText: '',
            ),
          ),

          const SizedBox(height: 16),
          _GiftPeopleField(
            peoples: _userData.peoples,
            peopleId: _peopleId,
            onChanged: _choosePeople,
          ),

          const SizedBox(height: 16),
          GiftOccasionField(
            userData: _userData,
            peopleId: _peopleId,
            occasion: _occasion,
            onChanged: _chooseOccasion,
            onAddEvent: _isAddingEvent ? null : _addEvent,
            errorText: _addEventError,
          ),

          const SizedBox(height: 8),
          ExpansionTile(
            title: const Text('Prix, lien, notes et achat'),
            leading: const Icon(Icons.tune),
            initiallyExpanded: !_isCreation,
            maintainState: true,
            tilePadding: EdgeInsets.zero,
            shape: const Border(),
            childrenPadding: const EdgeInsets.only(top: 8, bottom: 8),
            children: _buildDetails(),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDetails() {
    return [
      PriceField(controller: _priceController),

      const SizedBox(height: 16),
      TextFormField(
        controller: _linkController,
        keyboardType: TextInputType.url,
        textInputAction: TextInputAction.next,
        maxLength: Constantes.maxGiftLinkLength,
        validator: (value) => validateOptionalText(
          value,
          maxLength: Constantes.maxGiftLinkLength,
        ),
        decoration: const InputDecoration(
          labelText: 'Lien (boutique...)',
          prefixIcon: Icon(Icons.link),
          counterText: '',
        ),
      ),

      const SizedBox(height: 16),
      TextFormField(
        controller: _descriptionController,
        textCapitalization: TextCapitalization.sentences,
        minLines: 2,
        maxLines: 5,
        maxLength: Constantes.maxGiftDescriptionLength,
        validator: (value) => validateOptionalText(
          value,
          maxLength: Constantes.maxGiftDescriptionLength,
        ),
        decoration: const InputDecoration(
          labelText: 'Notes (taille, couleur...)',
          prefixIcon: Icon(Icons.notes),
          counterText: '',
        ),
      ),

      const SizedBox(height: 8),
      GiftPurchaseFields(
        purchase: _purchase,
        onChanged: (purchase) => setState(() => _purchase = purchase),
      ),
    ];
  }
}

/// Field of the person the gift is for: a gift can move to another person.
class _GiftPeopleField extends StatelessWidget {
  const _GiftPeopleField({
    required this.peoples,
    required this.peopleId,
    required this.onChanged,
  });

  final List<People> peoples;
  final int peopleId;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      initialValue: peopleId,
      isExpanded: true,
      onChanged: (chosenPeopleId) {
        if (chosenPeopleId != null) onChanged(chosenPeopleId);
      },
      decoration: const InputDecoration(
        labelText: 'Pour qui ?',
        prefixIcon: Icon(Icons.person_outline),
      ),
      items: [
        for (final people in peoples)
          DropdownMenuItem<int>(
            value: people.id,
            child: Text(people.fullName, overflow: TextOverflow.ellipsis),
          ),
      ],
    );
  }
}
