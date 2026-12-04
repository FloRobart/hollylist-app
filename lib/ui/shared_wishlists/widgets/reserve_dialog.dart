import 'package:hollylist_app/config/constantes.dart';
import 'package:flutter/material.dart';

/// Asks the relative who reserves a wish for its name, which the other relatives will see.
/// Returns the typed name, possibly empty, or null if the relative changes its mind.
Future<String?> showReserveDialog(
  BuildContext context, {
  required String wishName,
  required String ownerName,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _ReserveDialog(wishName: wishName, ownerName: ownerName),
  );
}

class _ReserveDialog extends StatefulWidget {
  const _ReserveDialog({required this.wishName, required this.ownerName});

  final String wishName;
  final String ownerName;

  @override
  State<_ReserveDialog> createState() => _ReserveDialogState();
}

class _ReserveDialogState extends State<_ReserveDialog> {
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _confirm() => Navigator.of(context).pop(_nameController.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    /* The name of the wish stays out of the title: a long name, or one with its own quotes,
       would make it hard to read */
    return AlertDialog(
      title: const Text('Vous offrez ce cadeau ?'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.wishName,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Les autres proches verront qu\'il est réservé, pour ne pas '
              'l\'acheter aussi. ${widget.ownerName} ne le saura pas.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              maxLength: Constantes.maxReservedByLength,
              onSubmitted: (_) => _confirm(),
              decoration: const InputDecoration(
                labelText: 'Votre prénom (facultatif)',
                hintText: 'Ex : Mamie',
                prefixIcon: Icon(Icons.person_outline),
                counterText: '',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Vous pourrez annuler depuis cet appareil.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        FilledButton(onPressed: _confirm, child: const Text('Je l\'offre')),
      ],
    );
  }
}
