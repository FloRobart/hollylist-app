import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/domain/use_cases/reminders/reminder_usecase.dart';
import 'package:hollylist_app/routing/router.dart';
import 'package:hollylist_app/ui/app_lock/widgets/app_lock_gate.dart';
import 'package:hollylist_app/ui/core/themes/theme.dart';
import 'package:hollylist_app/ui/core/themes/theme_controller.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Root of the application.
class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  @override
  void initState() {
    super.initState();

    /* A tap on a reminder opens its page, under the screen of the code */
    final router = ref.read(routerProvider);
    ref.read(reminderUseCaseProvider).initialize(router.go);
  }

  Locale _buildLocaleFromConfig(String localeConfig) {
    final normalized = localeConfig.trim().replaceAll('-', '_');
    final parts = normalized.split('_');
    final languageCode = parts.isNotEmpty && parts.first.isNotEmpty
        ? parts.first.toLowerCase()
        : 'fr';
    final countryCode = parts.length > 1 && parts[1].isNotEmpty
        ? parts[1].toUpperCase()
        : null;
    return Locale(languageCode, countryCode);
  }

  @override
  Widget build(BuildContext context) {
    final themeModeAsync = ref.watch(themeControllerProvider);
    final themeMode = themeModeAsync.value ?? ThemeMode.system;
    final appLocale = _buildLocaleFromConfig(AppConfig.localization);

    /* Kept alive as long as the application */
    ref.watch(remindersSynchronizerProvider);

    return MaterialApp.router(
      /* Title */
      title: AppConfig.appName,

      /* Localization */
      locale: appLocale,
      supportedLocales: [appLocale],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      /* Theming */
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,

      /* Routing */
      routerConfig: ref.watch(routerProvider),

      /* Lock: above every page, so that none of them can be seen before the code is typed */
      builder: (_, child) =>
          AppLockGate(child: child ?? const SizedBox.shrink()),

      /* Debug */
      debugShowCheckedModeBanner: false,
    );
  }
}
