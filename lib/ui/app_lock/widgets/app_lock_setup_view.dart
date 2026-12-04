import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:hollylist_app/ui/app_lock/widgets/new_code_pad.dart';
import 'package:hollylist_app/ui/auth/widgets/auth_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Choice of the code, the first time.
class AppLockSetupView extends ConsumerWidget {
  const AppLockSetupView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AuthBase(
      title: 'Choisissez un code',
      body: Column(
        children: [
          const Text(
            'Il sera demandé à chaque ouverture, sur tous vos appareils, pour que vos proches ne voient pas leurs cadeaux.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          NewCodePad(onChosen: ref.read(appLockViewModelProvider).setCode),
        ],
      ),
    );
  }
}
