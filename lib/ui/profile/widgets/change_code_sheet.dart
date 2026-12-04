import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:hollylist_app/ui/app_lock/widgets/code_pad.dart';
import 'package:hollylist_app/ui/app_lock/widgets/new_code_pad.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Asks for the current code, then for the new one. Returns true once the code is changed.
Future<bool> showChangeCodeSheet(BuildContext context) async {
  final isChanged = await showSheet<bool>(
    context,
    (_) => const _ChangeCodeSheet(),
  );

  return isChanged ?? false;
}

class _ChangeCodeSheet extends ConsumerStatefulWidget {
  const _ChangeCodeSheet();

  @override
  ConsumerState<_ChangeCodeSheet> createState() => _ChangeCodeSheetState();
}

class _ChangeCodeSheetState extends ConsumerState<_ChangeCodeSheet> {
  String? _currentCode;
  String? _errorMessage;

  Future<void> _receiveCurrentCode(String code) async {
    setState(() {
      _currentCode = code;
      _errorMessage = null;
    });
  }

  /// The server checks the current code at the same time: a wrong one is asked again.
  Future<String?> _changeCode(String newCode) async {
    final errorMessage = await ref
        .read(appLockViewModelProvider)
        .changeCode(_currentCode!, newCode);
    if (!mounted) return null;

    if (errorMessage == null) {
      Navigator.of(context).pop(true);
      return null;
    }

    setState(() {
      _currentCode = null;
      _errorMessage = errorMessage;
    });
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        children: [
          Text(
            'Changer le code',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 20),
          if (_currentCode == null)
            CodePad(
              key: const ValueKey('current code'),
              instruction: 'Tapez votre code actuel',
              errorMessage: _errorMessage,
              onCompleted: _receiveCurrentCode,
            ),
          if (_currentCode != null)
            NewCodePad(key: const ValueKey('new code'), onChosen: _changeCode),
        ],
      ),
    );
  }
}
