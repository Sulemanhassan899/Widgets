import 'package:get/get.dart';
import 'package:widegts/views/screen/Demo/demo_screen.dart';

class AppRoutes {
  static final List<GetPage> pages = [
    GetPage(name: AppLinks.WidgetsShowSaseScreen, page: () => const WidgetsShowSaseScreen()),
  ];
}

class AppLinks {
  static const WidgetsShowSaseScreen = '/WidgetsShowSaseScreen';
}
