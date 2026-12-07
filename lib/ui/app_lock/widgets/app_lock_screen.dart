import 'package:hollylist_app/data/services/app_lock/app_lock_manager.dart';
import 'package:hollylist_app/ui/app_lock/widgets/app_lock_setup_view.dart';
import 'package:hollylist_app/ui/app_lock/widgets/app_lock_unlock_view.dart';
import 'package:hollylist_app/ui/auth/widgets/auth_base.dart';
import 'package:hollylist_app/ui/core/ui/widgets/error_retry_widget.dart';
import 'package:hollylist_app/ui/core/ui/widgets/loading_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen of the code: chosen (or declined) the first time, then typed each time the application opens.
class AppLockScreen extends ConsumerWidget {
  const AppLockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLockAsync = ref.watch(appLockManagerProvider);

    final error = appLockAsync.error;
    if (error != null) {
      return AuthBase(
        title: 'Connexion impossible',
        body: ErrorRetryWidget(
          error: error,
          onRetry: () => ref.invalidate(appLockManagerProvider),
        ),
      );
    }

    return switch (appLockAsync.value) {
      null => const LoadingScreen(),
      AppLockStatus.needsSetup => const AppLockSetupView(),
      /* Never shown while the application is open: kept for a status changing meanwhile */
      AppLockStatus.locked ||
      AppLockStatus.unlocked ||
      AppLockStatus.withoutCode => const AppLockUnlockView(),
    };
  }
}
