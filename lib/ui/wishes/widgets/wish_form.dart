import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';
import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/ui/core/ui/forms/form_validators.dart';
import 'package:hollylist_app/ui/core/ui/forms/price_field.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:flutter/material.dart';

/// Form of a wish, to create it or to change it. Gives back a [WishUpsert] once it is valid.
/// Only its name is required: the price, the link and the details can be unfolded.
class WishForm extends StatefulWidget {
  const WishForm({super.key, this.initialWish});

  /// The wish to change, or null to create one.
  final Wish? initialWish;

  @override
  State<WishForm> createState() => _WishFormState();
}

class _WishFormState extends State<WishForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _linkController;
  late final TextEditingController _descriptionController;

  bool get _isCreation => widget.initialWish == null;

  @override
  void initState() {
    super.initState();
    final wish = widget.initialWish;

    _nameController = TextEditingController(text: wish?.name ?? '');
    _priceController = TextEditingController(
      text: formatPriceForField(wish?.price ?? 0),
    );
    _linkController = TextEditingController(text: wish?.link ?? '');
    _descriptionController = TextEditingController(
      text: wish?.description ?? '',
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

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      WishUpsert(
        name: _nameController.text.trim(),
        description: emptyToNull(_descriptionController.text),
        price: parsePrice(_priceController.text) ?? 0,
        link: emptyToNull(_linkController.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: FormSheetBody(
        title: _isCreation ? 'Ajouter une envie' : 'Modifier l\'envie',
        submitButton: SubmitButton(onPressed: _submit, label: 'Enregistrer'),
        children: [
          TextFormField(
            controller: _nameController,
            autofocus: _isCreation,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            maxLength: Constantes.maxWishNameLength,
            validator: (value) => validateRequiredText(
              value,
              maxLength: Constantes.maxWishNameLength,
            ),
            onFieldSubmitted: (_) => _submit(),
            decoration: const InputDecoration(
              labelText: 'Qu\'est-ce qui vous ferait plaisir ?',
              hintText: 'Ex : un livre de cuisine japonaise',
              prefixIcon: Icon(Icons.favorite_outline),
              counterText: '',
            ),
          ),

          const SizedBox(height: 8),
          ExpansionTile(
            title: const Text('Prix, lien et précisions'),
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
        maxLength: Constantes.maxWishLinkLength,
        validator: (value) => validateOptionalText(
          value,
          maxLength: Constantes.maxWishLinkLength,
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
        maxLength: Constantes.maxWishDescriptionLength,
        validator: (value) => validateOptionalText(
          value,
          maxLength: Constantes.maxWishDescriptionLength,
        ),
        decoration: const InputDecoration(
          labelText: 'Précisions (taille, couleur...)',
          prefixIcon: Icon(Icons.notes),
          counterText: '',
        ),
      ),
    ];
  }
}
