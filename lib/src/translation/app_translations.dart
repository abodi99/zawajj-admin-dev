import 'package:get/get.dart';

import 'arabic.dart';
import 'english.dart';
import 'swedish.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        ...EnglishTranslations().keys,
        ...ArabicTranslations().keys,
        ...SwedishTranslations().keys,
      };
}
