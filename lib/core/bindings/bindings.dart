import 'package:get/get.dart';

class InitialBindings implements Bindings {
  @override
  void dependencies() {
   // Get.put<AuthController>(AuthController());
  }
}

class HomeBindings implements Bindings {
  @override
  void dependencies() {}
}
