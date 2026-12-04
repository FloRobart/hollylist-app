import 'dart:async';

import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:hollylist_app/domain/use_cases/reminders/reminder_usecase.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides whether this device reminds the user of the events.
final remindersControllerProvider =
    AsyncNotifierProvider<RemindersController, RemindersStatus>(
      RemindersController.new,
    );

/// Plans the reminders again after each change of what the user has entered.
/// Several changes in a row are planned once.
final remindersSynchronizerProvider = Provider<void>((ref) {
  Timer? timer;
  ref.onDispose(() => timer?.cancel());

  ref.listen(userDataProvider, (_, userData) {
    if (!userData.hasValue) return;

    timer?.cancel();
    timer = Timer(
      _planningDelay,
      ref.read(remindersControllerProvider.notifier).planReminders,
    );
  });
});

const Duration _planningDelay = Duration(seconds: 2);

/// Enables and disables the reminders on this device.
class RemindersController extends AsyncNotifier<RemindersStatus> {
  ReminderUseCase get _useCase => ref.read(reminderUseCaseProvider);

  @override
  Future<RemindersStatus> build() async {
    /* Rebuilt at each login and logout: the reminders are the ones of the user */
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) return RemindersStatus.disabled;

    return _useCase.getStatus();
  }

  /// Asks the user for the permission, then enables the reminders. Returns what the user answers.
  Future<RemindersStatus> enable() async {
    final status = await _useCase.enable();
    state = AsyncData(status);

    return status;
  }

  Future<void> disable() async {
    await _useCase.disable();
    state = const AsyncData(RemindersStatus.disabled);
  }

  /// Plans the reminders to come. Never throws: the next change plans them again.
  Future<void> planReminders() async {
    if (state.value != RemindersStatus.enabled) return;

    try {
      await _useCase.planReminders();
    } catch (error) {
      debugPrint('Reminders not planned: $error');
    }
  }
}
