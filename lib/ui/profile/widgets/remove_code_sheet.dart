import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:hollylist_app/ui/app_lock/widgets/code_pad.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Asks for the current code, then removes it. Returns true once the code is removed.
Future<bool> showRemoveCodeSheet(BuildContext context) async {
  final isRemoved = await showSheet<bool>(
    context,
    (_) => const _RemoveCodeSheet(),
  );

  return isRemoved ?? false;
}

class _RemoveCodeSheet extends ConsumerStatefulWidget {
  const _RemoveCodeSheet();

  @override
  ConsumerState<_RemoveCodeSheet> createState() => _RemoveCodeSheetState();
}

class _RemoveCodeSheetState extends ConsumerState<_RemoveCodeSheet> {
  String? _errorMessage;

  /// The server checks the code: a wrong one is asked again.
  Future<void> _removeCode(String currentCode) async {
    final errorMessage = await ref
        .read(appLockViewModelProvider)
        .removeCode(currentCode);
    if (!mounted) return;

    if (errorMessage == null) {
      Navigator.of(context).pop(true);
      return;
    }

    setState(() => _errorMessage = errorMessage);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        children: [
          Text('Supprimer le code', style: theme.textTheme.titleLarge),

          const SizedBox(height: 8),

          Text(
            'HollyList s\'ouvrira sans code, sur tous vos appareils. Vous pourrez en choisir un autre depuis votre profil.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: 20),

          CodePad(
            instruction: 'Tapez votre code actuel',
            errorMessage: _errorMessage,
            onCompleted: _removeCode,
          ),
        ],
      ),
    );
  }
}
