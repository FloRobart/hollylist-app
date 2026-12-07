import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/data/services/app_lock/app_lock_manager.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/routing/route_guard.dart';
import 'package:hollylist_app/routing/router.dart';
import 'package:hollylist_app/ui/app_lock/widgets/app_lock_screen.dart';
import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/loading_screen.dart';
import 'package:hollylist_app/utils/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Covers the whole application until the code is typed. The pages below are hidden, not closed:
/// a form being filled in is still there once the code is typed.
/// A page anyone can open, such as a shared wishlist, is never covered: it shows nothing private.
class AppLockGate extends ConsumerStatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends ConsumerState<AppLockGate>
    with WidgetsBindingObserver {
  late final AppLifecycleListener _lifecycleListener;
  late final GoRouter _router;
  DateTime? _hiddenAt;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onHide: _rememberHiddenTime,
      onShow: _lockAfterAbsence,
    );
    WidgetsBinding.instance.addObserver(this);

    /* Whether the pages are covered depends on the page shown */
    _router = ref.read(routerProvider);
    _router.routerDelegate.addListener(_onPageChanged);
  }

  @override
  void dispose() {
    _router.routerDelegate.removeListener(_onPageChanged);
    WidgetsBinding.instance.removeObserver(this);
    _lifecycleListener.dispose();
    super.dispose();
  }

  void _onPageChanged() => setState(() {});

  bool get _isPublicPageShown {
    final location = _router.routerDelegate.currentConfiguration.uri.path;
    return isPublicRoute(location);
  }

  DateTime _readTime() => ref.read(clockProvider)();

  void _rememberHiddenTime() => _hiddenAt = _readTime();

  /// Asks for the code again when the user comes back after a while, with up-to-date data below.
  void _lockAfterAbsence() {
    final hiddenAt = _hiddenAt;
    if (hiddenAt == null) return;

    final absence = _readTime().difference(hiddenAt);
    if (absence >= Constantes.appLockDelay) {
      ref.read(appLockManagerProvider.notifier).lock();
    }
    if (absence >= Constantes.refreshDelay) retryLoadingUserData(ref);
  }

  /// The "back" button of Android must not close the pages hidden below: it leaves the application.
  @override
  Future<bool> didPopRoute() async {
    if (_findCover() == null) return false;

    await SystemNavigator.pop();
    return true;
  }

  /// What hides the pages, or null when they can be seen.
  Widget? _findCover() {
    if (_isPublicPageShown) return null;

    final authStatus = ref.read(authNotifierProvider);
    if (authStatus == AuthStatus.unknown) return const LoadingScreen();
    if (authStatus == AuthStatus.unauthenticated) return null;

    final appLockStatus = ref.read(appLockManagerProvider).value;
    return appLockStatus != null && appLockStatus.isOpen
        ? null
        : const AppLockScreen();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(authNotifierProvider);
    ref.watch(appLockManagerProvider);

    final cover = _findCover();
    final isCovered = cover != null;

    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeFocus(
          excluding: isCovered,
          child: TickerMode(
            enabled: !isCovered,
            child: Offstage(offstage: isCovered, child: widget.child),
          ),
        ),
        ?cover,
      ],
    );
  }
}
