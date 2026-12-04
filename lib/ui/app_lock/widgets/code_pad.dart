import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/ui/app_lock/view_models/digit_keys.dart';
import 'package:hollylist_app/ui/app_lock/widgets/code_dots.dart';
import 'package:hollylist_app/ui/app_lock/widgets/digit_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A code of 4 digits, typed on large buttons or with the keyboard. It is checked by itself after
/// the last digit: there is no button to validate it.
class CodePad extends StatefulWidget {
  const CodePad({
    super.key,
    required this.instruction,
    required this.onCompleted,
    this.errorMessage,
  });

  final String instruction;
  final String? errorMessage;

  /// Receives the typed code. The pad waits for its end, then becomes empty again.
  final Future<void> Function(String code) onCompleted;

  @override
  State<CodePad> createState() => _CodePadState();
}

class _CodePadState extends State<CodePad> {
  final _focusNode = FocusNode();
  String _code = '';
  bool _isBusy = false;

  @override
  void initState() {
    super.initState();

    /* Asked for, because "autofocus" gives up when a field of the page below had the focus */
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _addDigit(int digit) {
    if (_isBusy) return;

    setState(() => _code += '$digit');
    if (_code.length == Constantes.appLockCodeLength) _complete();
  }

  void _removeLastDigit() {
    if (_isBusy || _code.isEmpty) return;

    setState(() => _code = _code.substring(0, _code.length - 1));
  }

  Future<void> _complete() async {
    setState(() => _isBusy = true);
    await widget.onCompleted(_code);
    if (!mounted) return;

    setState(() {
      _code = '';
      _isBusy = false;
    });
  }

  KeyEventResult _handleKey(FocusNode _, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      _removeLastDigit();
      return KeyEventResult.handled;
    }

    final digit = findDigit(event.physicalKey);
    if (digit == null) return KeyEventResult.ignored;

    _addDigit(digit);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      onKeyEvent: _handleKey,
      child: Column(
        children: [
          Text(
            widget.instruction,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          CodeDots(typedDigitsCount: _code.length, isBusy: _isBusy),
          const SizedBox(height: 10),
          _CodeError(message: widget.errorMessage),
          const SizedBox(height: 4),
          _DigitButtons(
            onDigit: _isBusy ? null : _addDigit,
            onRemove: _isBusy ? null : _removeLastDigit,
          ),
        ],
      ),
    );
  }
}

/// Why the code was refused. Its place is kept without message, so that the buttons do not move.
class _CodeError extends StatelessWidget {
  const _CodeError({required this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 40),
      child: Semantics(
        liveRegion: true,
        child: Text(
          message ?? '',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.error,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// The digits, in the same order as on a phone.
class _DigitButtons extends StatelessWidget {
  const _DigitButtons({required this.onDigit, required this.onRemove});

  static const List<List<int>> _rows = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
  ];

  final ValueChanged<int>? onDigit;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final row in _rows)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [for (final digit in row) _buildDigit(digit)],
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const DigitButtonSpace(),
            _buildDigit(0),
            DigitButton.icon(
              icon: Icons.backspace_outlined,
              label: 'Effacer le dernier chiffre',
              onPressed: onRemove,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDigit(int digit) {
    return DigitButton(
      label: '$digit',
      onPressed: onDigit == null ? null : () => onDigit!(digit),
    );
  }
}
