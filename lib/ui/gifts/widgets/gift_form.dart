import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/gifts/upsert/gift_upsert.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/forms/form_validators.dart';
import 'package:hollylist_app/ui/core/ui/forms/price_field.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_occasion_field.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_purchase_fields.dart';
import 'package:flutter/material.dart';

/// Form of a gift, to create it or to change it. Gives back a [GiftUpsert] once it is valid.
/// The essential comes first: what, for whom and for which occasion. The rest can be unfolded.
class GiftForm extends StatefulWidget {
  const GiftForm({
    super.key,
    required this.userData,
    this.initialGift,
    this.initialPeopleId,
    this.initialOccasion = GiftOccasion.idea,
  });

  final UserData userData;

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

  bool get _isCreation => widget.initialGift == null;

  @override
  void initState() {
    super.initState();
    final gift = widget.initialGift;

    _nameController = TextEditingController(text: gift?.name ?? '');
    _priceController = TextEditingController(
      text: formatPriceForField(gift?.price ?? 0),
    );
    _linkController = TextEditingController(text: gift?.link ?? '');
    _descriptionController = TextEditingController(
      text: gift?.description ?? '',
    );
    _peopleId =
        gift?.peopleId ??
        widget.initialPeopleId ??
        widget.userData.peoples.first.id;
    _occasion = gift == null
        ? widget.initialOccasion
        : GiftOccasion.ofGift(gift, widget.userData);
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
            peoples: widget.userData.peoples,
            peopleId: _peopleId,
            onChanged: _choosePeople,
          ),

          const SizedBox(height: 16),
          GiftOccasionField(
            userData: widget.userData,
            peopleId: _peopleId,
            occasion: _occasion,
            onChanged: (occasion) => setState(() => _occasion = occasion),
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
