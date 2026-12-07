import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:hollylist_app/ui/app_lock/widgets/new_code_pad.dart';
import 'package:hollylist_app/ui/auth/widgets/auth_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Choice of the code, the first time. The user can also choose to have none.
class AppLockSetupView extends ConsumerStatefulWidget {
  const AppLockSetupView({super.key});

  @override
  ConsumerState<AppLockSetupView> createState() => _AppLockSetupViewState();
}

class _AppLockSetupViewState extends ConsumerState<AppLockSetupView> {
  bool _isChoosingWithoutCode = false;
  String? _withoutCodeErrorMessage;

  /// The application opens by itself once the choice is saved.
  Future<void> _chooseWithoutCode() async {
    setState(() {
      _isChoosingWithoutCode = true;
      _withoutCodeErrorMessage = null;
    });

    final errorMessage = await ref
        .read(appLockViewModelProvider)
        .chooseWithoutCode();
    if (!mounted) return;

    setState(() {
      _isChoosingWithoutCode = false;
      _withoutCodeErrorMessage = errorMessage;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AuthBase(
      title: 'Choisissez un code',
      body: Column(
        children: [
          const Text(
            'Il sera demandé à chaque ouverture, sur tous vos appareils, pour que vos proches ne voient pas leurs cadeaux.',
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          NewCodePad(onChosen: ref.read(appLockViewModelProvider).setCode),

          const SizedBox(height: 8),

          TextButton(
            onPressed: _isChoosingWithoutCode ? null : _chooseWithoutCode,
            child: const Text('Ne pas mettre de code'),
          ),

          Text(
            'Vous pourrez en choisir un plus tard, depuis votre profil.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),

          if (_withoutCodeErrorMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              _withoutCodeErrorMessage!,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
