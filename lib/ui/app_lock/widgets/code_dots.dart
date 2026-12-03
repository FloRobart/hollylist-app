import 'package:hollylist_app/config/constantes.dart';
import 'package:flutter/material.dart';

/// One dot for each digit of the code, filled once the digit is typed. The digits stay hidden.
class CodeDots extends StatelessWidget {
  const CodeDots({
    super.key,
    required this.typedDigitsCount,
    required this.isBusy,
  });

  static const double _dotSize = 18;

  final int typedDigitsCount;

  /// Whether the code is being checked.
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    if (isBusy) {
      return const SizedBox.square(
        dimension: _dotSize,
        child: CircularProgressIndicator(strokeWidth: 2.5),
      );
    }

    return Semantics(
      label:
          '$typedDigitsCount chiffres tapés sur ${Constantes.appLockCodeLength}',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var index = 0; index < Constantes.appLockCodeLength; index++)
            _CodeDot(size: _dotSize, isFilled: index < typedDigitsCount),
        ],
      ),
    );
  }
}

class _CodeDot extends StatelessWidget {
  const _CodeDot({required this.size, required this.isFilled});

  final double size;
  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Container(
      width: size,
      height: size,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isFilled ? color : Colors.transparent,
        border: Border.all(color: color, width: 2),
      ),
    );
  }
}
