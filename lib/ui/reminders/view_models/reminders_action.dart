import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Actions of the user on the reminders, and their messages.
class RemindersAction {
  RemindersAction({required this.context, required this.ref});

  final BuildContext context;
  final WidgetRef ref;

  /// Enables or disables the reminders on this device.
  Future<void> setEnabled(bool isEnabled) async {
    final controller = ref.read(remindersControllerProvider.notifier);

    try {
      final status = isEnabled
          ? await controller.enable()
          : await _disable(controller);
      if (!context.mounted) return;
      showMessage(context, _describe(status));
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  Future<RemindersStatus> _disable(RemindersController controller) async {
    await controller.disable();
    return RemindersStatus.disabled;
  }

  String _describe(RemindersStatus status) {
    return switch (status) {
      RemindersStatus.enabled => 'Rappels activés.',
      RemindersStatus.disabled => 'Rappels désactivés.',
      RemindersStatus.blocked => 'Les notifications sont bloquées. Autorisez-les dans les réglages de votre appareil.',
      RemindersStatus.unsupported =>
        'Les rappels ne sont pas disponibles sur cet appareil.',
    };
  }
}
