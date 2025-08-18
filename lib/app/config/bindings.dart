import 'package:get/get.dart';

import '../../shared/controllers/auth.controller.dart';
import '../../shared/controllers/document.controller.dart';
import '../../screens/home/home.controller.dart';

/// This class is used to register and manage global bindings for GetX controllers
class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Register Auth controller as permanent binding (won't be garbage collected)
    Get.put<AuthController>(AuthController(), permanent: true);

    // Lazy load document controller (will be created when needed)
    Get.lazyPut<DocumentController>(() => DocumentController());

    // Register the home controller lazily - will be initialized by the Home widget
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
  }
}
