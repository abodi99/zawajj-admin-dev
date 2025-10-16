import 'dart:ui';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService {
  static final GetStorage _storage = GetStorage();

  // Add methods to save and retrieve onboarding status
  static void saveOnboardingStatus(bool status) {
    _storage.write('onboardingScreen', status);
  }

  static bool? getOnboardingStatus() {
    return _storage.read('onboardingScreen');
  }

  // Add methods to save and retrieve the chosen language
  static void saveLanguage(String languageCode) {
    _storage.write('languageCode', languageCode);
  }

  static String? getLanguage() {
    String? languageCode = _storage.read('languageCode');
    return languageCode;
  }

  // Add method to get the initial locale
  static Locale getInitialLocale() {
    String? savedLanguageCode = getLanguage();
    Locale initialLocale;

    if (savedLanguageCode != null) {
      initialLocale = Locale(
          savedLanguageCode.split('_')[0], savedLanguageCode.split('_')[1]);
    } else {
      // Get the device locale
      Locale deviceLocale = Get.deviceLocale ?? const Locale('sv', 'SE');
      if (deviceLocale.languageCode != 'sv' &&
          deviceLocale.languageCode != 'en' &&
          deviceLocale.languageCode != 'ar') {
        deviceLocale = const Locale('sv', 'SE');
      }
      initialLocale = deviceLocale;
      // Save the device locale as the initial language
      saveLanguage('${deviceLocale.languageCode}_${deviceLocale.countryCode}');
    }

    return initialLocale;
  }

  // Add method to change language
  static void changeLanguage(String languageCode) {
    var locale = Locale(languageCode.split('_')[0], languageCode.split('_')[1]);
    Get.updateLocale(locale);
    saveLanguage(languageCode);
  }
}
