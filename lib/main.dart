// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:widegts/config/routes/routes.dart';
import 'package:widegts/config/theme/dark_theme.dart';
import 'package:widegts/config/theme/light_theme.dart';
import 'package:widegts/config/theme/theme_controller.dart';
import 'package:widegts/constants/app_colors.dart';
import 'package:widegts/localization/lang/languages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  Get.put(ThemeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // final ThemeController themeController = Get.find();
    return GetBuilder<ThemeController>(
      builder:
          (controller) => GetMaterialApp(
            theme: ThemeData(
              useMaterial3: true,
              scaffoldBackgroundColor: kbackground,
            ),
            translations: Localization(),
            locale: Localization.currentLocale,
            fallbackLocale: Localization.fallBackLocale,
            debugShowCheckedModeBanner: false,
            debugShowMaterialGrid: false,

            // theme: lightTheme,
            // darkTheme: darkTheme,
            // themeMode: themeController.theme,
            initialRoute: AppLinks.WidgetsShowSaseScreen,
            getPages: AppRoutes.pages,
          ),
    );
  }
}
