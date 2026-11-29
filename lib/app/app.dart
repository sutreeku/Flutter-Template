import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalCupertinoLocalizations, GlobalMaterialLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:komandor_start/app/router.dart';
import 'package:komandor_start/shared/config/env_providers.dart';
import 'package:komandor_start/shared/i18n/translations.g.dart';
import 'package:komandor_start/shared/ui/app_theme.dart';
import 'package:komandor_start/shared/ui/error_snackbar.dart';
import 'package:komandor_start/shared/ui/offline_banner_host.dart';

class KomandorStartApp extends ConsumerWidget {
  const KomandorStartApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final env = ref.watch(envConfigProvider);

    return MaterialApp.router(
      title: env.appDisplayName,
      theme: buildAppTheme(),
      routerConfig: router,
      locale: TranslationProvider.of(context).flutterLocale,
      supportedLocales: AppLocaleUtils.supportedLocales,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return ErrorSnackbarHost(
          child: OfflineBannerHost(child: child ?? const SizedBox.shrink()),
        );
      },
    );
  }
}
