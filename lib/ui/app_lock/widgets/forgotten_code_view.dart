import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:hollylist_app/ui/auth/widgets/auth_base.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Explains what happens when the code is forgotten, step by step, before logging the user out.
class ForgottenCodeView extends ConsumerStatefulWidget {
  const ForgottenCodeView({super.key, required this.onCancel});

  final VoidCallback onCancel;

  @override
  ConsumerState<ForgottenCodeView> createState() => _ForgottenCodeViewState();
}

class _ForgottenCodeViewState extends ConsumerState<ForgottenCodeView> {
  static const List<String> _steps = [
    'Vous êtes déconnecté de cet appareil.',
    'Vous vous reconnectez avec le code reçu par email.',
    'Vous choisissez un nouveau code à 4 chiffres.',
  ];

  bool _isSubmitting = false;

  /// The login screen opens by itself once the user is logged out.
  Future<void> _forgetCode() async {
    setState(() => _isSubmitting = true);
    await ref.read(appLockViewModelProvider).forgetCode();
    if (mounted) setState(() => _isSubmitting = false);
  }

  @override
  Widget build(BuildContext context) {
    return AuthBase(
      title: 'Code oublié ?',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Pas de panique, rien n\'est perdu :'),
          const SizedBox(height: 12),
          for (final (index, step) in _steps.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text('${index + 1}. $step'),
            ),
          const SizedBox(height: 12),
          SubmitButton(
            onPressed: _forgetCode,
            label: 'Me déconnecter et continuer',
            isLoading: _isSubmitting,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: _isSubmitting ? null : widget.onCancel,
            child: const Text('Retour'),
          ),
        ],
      ),
    );
  }
}
