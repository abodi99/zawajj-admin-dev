import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/common_widgets/Users/unknown_widget.dart';
import 'package:zawajj/src/routing/routes.dart';
import 'package:zawajj/src/translation/app_translations.dart';
import 'src/utils/theme/theme.dart';

class App extends StatelessWidget {
  final Locale initialLocale;

  const App({super.key, required this.initialLocale});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      useInheritedMediaQuery: true,
      translations: AppTranslations(),
      locale: initialLocale,
      fallbackLocale: const Locale('en', 'US'),
      themeMode: ThemeMode.system,
      darkTheme: TAppTheme.darkTheme,
      theme: TAppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.login,
      getPages: AppRoutes.routes,
      unknownRoute: GetPage(
        name: '/not-found',
        page: () => const UnknownRouteScreen(),
      ),
      defaultTransition: Transition.fade,
    );
  }
}
