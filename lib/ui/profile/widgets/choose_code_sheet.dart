import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:hollylist_app/ui/app_lock/widgets/new_code_pad.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Asks twice for a new code, for a user who chose to have none. Returns true once the code is set.
Future<bool> showChooseCodeSheet(BuildContext context) async {
  final isChosen = await showSheet<bool>(
    context,
    (_) => const _ChooseCodeSheet(),
  );

  return isChosen ?? false;
}

class _ChooseCodeSheet extends ConsumerWidget {
  const _ChooseCodeSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    /// Closes the sheet once the code is saved. Otherwise, the pad shows why.
    Future<String?> chooseCode(String code) async {
      final errorMessage = await ref
          .read(appLockViewModelProvider)
          .setCode(code);
      if (errorMessage == null && context.mounted) {
        Navigator.of(context).pop(true);
      }

      return errorMessage;
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        children: [
          Text('Choisir un code', style: theme.textTheme.titleLarge),

          const SizedBox(height: 8),

          Text(
            'Il sera demandé à chaque ouverture, sur tous vos appareils, pour que vos proches ne voient pas leurs cadeaux.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: 20),

          NewCodePad(onChosen: chooseCode),
        ],
      ),
    );
  }
}
