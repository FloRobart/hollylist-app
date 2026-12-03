import 'package:flutter/material.dart';

/// Opens a form in a sheet at the bottom of the screen. Returns what the form gives back once it
/// is valid, or null if the user closes it.
Future<T?> showFormSheet<T>(BuildContext context, Widget form) {
  return showSheet<T>(context, (_) => form);
}

/// Opens a sheet at the bottom of the screen, over the navigation: there is only one thing to do at a time.
Future<T?> showSheet<T>(BuildContext context, WidgetBuilder builder) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: builder,
  );
}

/// Scrolling content of a form sheet, which stays above the keyboard. The button that validates
/// the form stays visible at the bottom.
class FormSheetBody extends StatelessWidget {
  const FormSheetBody({
    super.key,
    required this.title,
    required this.children,
    required this.submitButton,
  });

  final String title;
  final List<Widget> children;
  final Widget submitButton;

  @override
  Widget build(BuildContext context) {
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...children,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: submitButton,
          ),
        ],
      ),
    );
  }
}
