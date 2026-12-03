import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:hollylist_app/ui/app_lock/widgets/code_pad.dart';
import 'package:hollylist_app/ui/app_lock/widgets/forgotten_code_view.dart';
import 'package:hollylist_app/ui/auth/widgets/auth_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Typing of the code, each time the application opens.
class AppLockUnlockView extends ConsumerStatefulWidget {
  const AppLockUnlockView({super.key});

  @override
  ConsumerState<AppLockUnlockView> createState() => _AppLockUnlockViewState();
}

class _AppLockUnlockViewState extends ConsumerState<AppLockUnlockView> {
  String? _errorMessage;
  bool _isCodeForgotten = false;

  /// The application opens by itself after the right code.
  Future<void> _unlock(String code) async {
    final errorMessage = await ref.read(appLockViewModelProvider).unlock(code);
    if (!mounted) return;

    setState(() => _errorMessage = errorMessage);
  }

  @override
  Widget build(BuildContext context) {
    if (_isCodeForgotten) {
      return ForgottenCodeView(
        onCancel: () => setState(() => _isCodeForgotten = false),
      );
    }

    return AuthBase(
      title: 'HollyList est verrouillé',
      body: Column(
        children: [
          CodePad(
            instruction: 'Tapez votre code',
            errorMessage: _errorMessage,
            onCompleted: _unlock,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => setState(() => _isCodeForgotten = true),
            child: const Text('Code oublié ?'),
          ),
        ],
      ),
    );
  }
}
