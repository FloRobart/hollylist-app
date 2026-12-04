import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/error_retry_widget.dart';
import 'package:hollylist_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Waits for what the user has entered, then builds the content of the page.
/// Meanwhile, shows a loading indicator, or an error with a button to try again.
class UserDataBuilder extends ConsumerWidget {
  const UserDataBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, UserData userData) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userDataAsync = ref.watch(userDataProvider);

    final userData = userDataAsync.value;
    if (userData != null) return builder(context, userData);

    final error = userDataAsync.error;
    if (error == null) return const LoadingWidget();

    return ErrorRetryWidget(
      error: error,
      onRetry: () => retryLoadingUserData(ref),
    );
  }
}
