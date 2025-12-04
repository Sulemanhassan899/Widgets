import 'dart:ui';

import 'package:get/get.dart';
import 'package:widegts/localization/lang/en_DE.dart';
import 'package:widegts/localization/lang/en_FR.dart';
import 'package:widegts/localization/lang/en_K0.dart';
import 'package:widegts/localization/lang/en_US.dart';
import 'package:widegts/localization/lang/es_ES.dart';
import 'package:widegts/localization/lang/ru_RU.dart';
import 'package:widegts/localization/lang/zh_CN.dart';
import 'package:widegts/localization/lang/zh_Hant.dart';
import 'package:widegts/localization/lang/zh_YUE.dart';


class LanguagesManager extends Translations {
  Map<String, Map<String, String>> get keys => {
        'en_US': English,
        'zh_CN': Chinese,
        'en_DE': German,
        'en_ES': Spanish,
        'zh_Hant': ChineseTraditional,
        'en_FR': French,
        'zh_YUE': ChineseSimplified,
        'ru_RU': Russian,
        'en_KO': Korean,
      };
  void changeLanguage(String langCode, String countryCode) {
    final locale = Locale(langCode, countryCode);
    Get.updateLocale(locale); // Forces immediate state update
  }
}

class LanguageController extends GetxController {
  static LanguageController instance = Get.find<LanguageController>();
  RxInt currentIndex = RxInt(0);
  RxBool isEnglish = true.obs;

  void onLanguageChanged(String lang, int index) async {
    currentIndex.value = index;
    Localization().selectedLocale(lang);
    // await UserSimplePreferences.setLanguageIndex(index);
    isEnglish.value = currentIndex.value == 0;
  }

  String getCurrentLocale() {
    final localeMap = {
      0: 'en', // English
      1: 'zh', //Chinese
      2: 'en', //German
      3: 'es', // Spanish
      4: 'zh', // Chinese Traditional
      5: 'en', // French
      6: 'zh', // Simplified Chinese
      7: 'ru', // russian
      8: 'en', // korean
    };
    return localeMap[currentIndex.value] ?? 'en';
  }
}

class Localization extends Translations {
  static Locale currentLocale = const Locale('en', 'US');
  static Locale fallBackLocale = const Locale('en', 'US');

  final List<String> languages = [
    'English',
    'Chinese',
    'German',
    'Spanish',
    'Chinese Traditional',
    'French',
    'Simplified Chinese',
    'Russian',
    'Korean',
  ];

  final List<Locale> locales = [
    const Locale('en', 'US'),
    const Locale('zh', 'CN'),
    const Locale('en', 'DE'),
    const Locale('en', 'ES'),
    const Locale('zh', 'Hant'),
    const Locale('en', 'FR'),
    const Locale('zh', 'YUE'),
    const Locale('ru', 'RU'),
    const Locale('en', 'KO'),
  ];

  void selectedLocale(String lang) {
    final locale = _getLocaleFromLanguage(lang);
    currentLocale = locale;
    Get.updateLocale(currentLocale);
  }

  Locale _getLocaleFromLanguage(String lang) {
    for (int i = 0; i < languages.length; i++) {
      if (lang == languages[i]) {
        return locales[i];
      }
    }
    return Get.locale!;
  }

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': English,
        'zh_CN': Chinese,
        'en_DE': German,
        'en_ES': Spanish,
        'zh_Hant': ChineseTraditional,
        'en_FR': French,
        'zh_YUE': ChineseSimplified,
        'ru_RU': Russian,
        'en_KO': Korean,
      };
}
