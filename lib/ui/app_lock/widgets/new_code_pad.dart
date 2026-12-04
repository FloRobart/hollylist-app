import 'package:hollylist_app/ui/app_lock/widgets/code_pad.dart';
import 'package:flutter/material.dart';

/// Asks for a new code twice, so that a typing mistake does not lock the user out.
class NewCodePad extends StatefulWidget {
  const NewCodePad({super.key, required this.onChosen});

  /// Receives the new code. Returns the message to show, or null when it is accepted.
  final Future<String?> Function(String code) onChosen;

  @override
  State<NewCodePad> createState() => _NewCodePadState();
}

class _NewCodePadState extends State<NewCodePad> {
  String? _firstCode;
  String? _errorMessage;

  Future<void> _receiveCode(String code) async {
    final firstCode = _firstCode;
    if (firstCode == null) {
      setState(() {
        _firstCode = code;
        _errorMessage = null;
      });
      return;
    }

    final errorMessage = code == firstCode
        ? await widget.onChosen(code)
        : 'Les deux codes sont différents. Recommencez.';
    if (!mounted) return;

    setState(() {
      _firstCode = null;
      _errorMessage = errorMessage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CodePad(
      instruction: _firstCode == null
          ? 'Tapez un code à 4 chiffres'
          : 'Tapez-le une deuxième fois',
      errorMessage: _errorMessage,
      onCompleted: _receiveCode,
    );
  }
}
