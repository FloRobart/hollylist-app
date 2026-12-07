import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/config/assets.dart';
import 'package:hollylist_app/domain/use_cases/app_lock/app_lock_usecase.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Header of a page: its title and the way back, or the logo of the application on the main pages.
class Header extends ConsumerWidget implements PreferredSizeWidget {
  const Header({
    super.key,
    this.title,
    this.actions = const [],
    this.isPublicPage = false,
  });

  /// The title of the page, null on the main pages.
  final String? title;

  /// The actions of the page, before the ones of the application.
  final List<Widget> actions;

  /// Whether anyone can open the page, without session: the actions of the session
  /// (lock, profile) would mean nothing there.
  final bool isPublicPage;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  /// Goes back to the former page, or to the home page when there is none: the address of this
  /// page was opened directly.
  void _goBack(BuildContext context) {
    final router = GoRouter.of(context);
    if (router.canPop()) return router.pop();

    router.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageTitle = title;

    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: pageTitle == null ? NavigationToolbar.kMiddleSpacing : 0,
      leading: pageTitle == null
          ? null
          : IconButton(
              onPressed: () => _goBack(context),
              tooltip: 'Retour',
              icon: const Icon(Icons.arrow_back),
            ),
      title: pageTitle == null
          ? const _ApplicationName()
          : Text(pageTitle, overflow: TextOverflow.ellipsis),
      actions: [
        ...actions,

        /* Locks the application, before lending the device for example. Without a code,
           there is nothing to lock */
        if (!isPublicPage && ref.watch(hasAppLockCodeProvider))
          IconButton(
            onPressed: () => ref.read(appLockUseCaseProvider).lock(),
            tooltip: 'Verrouiller HollyList',
            icon: const Icon(Icons.lock_outline),
          ),

        if (pageTitle == null && !isPublicPage)
          IconButton(
            onPressed: () => context.push(AppRoutes.profile),
            tooltip: 'Mon profil et mes réglages',
            icon: const Icon(Icons.account_circle_outlined, size: 28),
          ),

        const SizedBox(width: 8),
      ],
    );
  }
}

/// The logo and the name of the application.
class _ApplicationName extends StatelessWidget {
  const _ApplicationName();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(Assets.logo192, height: 36),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            AppConfig.appName,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
