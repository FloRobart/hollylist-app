import 'package:hollylist_app/ui/core/ui/widgets/header.dart';
import 'package:flutter/material.dart';

/// Frame of the pages: the header, the content that can be pulled down to load it again, and the main action.
class BaseApp extends StatelessWidget {
  const BaseApp({
    super.key,
    required this.body,
    required this.onRefresh,
    this.title,
    this.actions = const [],
    this.floatingActionButton,
    this.isPublicPage = false,
  });

  /* On a large screen, the lines would be too long to read */
  static const double _maxContentWidth = 760;

  /* Room for the button of the bottom of the screen, which would hide the end of the content */
  static const double _bottomSpace = 96;

  /// The title of the page, null on the main pages.
  final String? title;
  final List<Widget> actions;
  final Widget body;
  final Future<void> Function() onRefresh;
  final Widget? floatingActionButton;

  /// Whether anyone can open the page, without session (see [Header.isPublicPage]).
  final bool isPublicPage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        title: title,
        actions: actions,
        isPublicPage: isPublicPage,
      ),

      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(bottom: _bottomSpace),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - _bottomSpace,
                ),
                child: _CenteredColumn(child: body),
              ),
            );
          },
        ),
      ),

      floatingActionButton: floatingActionButton,
    );
  }
}

/// Keeps the content at the top of the page, in a column that is not too wide.
class _CenteredColumn extends StatelessWidget {
  const _CenteredColumn({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: BaseApp._maxContentWidth),
        child: child,
      ),
    );
  }
}
