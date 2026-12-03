import 'package:flutter/material.dart';

const double _buttonSize = 68;
const double _buttonMargin = 6;

/// A large round button: a digit, or an icon.
class DigitButton extends StatelessWidget {
  const DigitButton({super.key, required this.label, required this.onPressed})
    : icon = null;

  const DigitButton.icon({
    super.key,
    required IconData this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData? icon;

  /// The digit, or what the icon does for a screen reader.
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonIcon = icon;

    return Padding(
      padding: const EdgeInsets.all(_buttonMargin),
      child: Material(
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        color: buttonIcon == null
            ? theme.colorScheme.surfaceContainerHighest
            : Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          canRequestFocus: false,
          child: SizedBox.square(
            dimension: _buttonSize,
            child: Center(
              child: buttonIcon == null
                  ? Text(label, style: theme.textTheme.headlineSmall)
                  : Icon(buttonIcon, semanticLabel: label),
            ),
          ),
        ),
      ),
    );
  }
}

/// The place of a button, without button.
class DigitButtonSpace extends StatelessWidget {
  const DigitButtonSpace({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(dimension: _buttonSize + 2 * _buttonMargin);
  }
}
