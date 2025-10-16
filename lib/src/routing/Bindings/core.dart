import 'package:get/get.dart';
import 'package:zawajj/src/features/core_feature/user/controllers/Cloud_functions_service.dart';
import 'package:zawajj/src/features/core_feature/user/controllers/user_controller.dart';
import 'package:zawajj/src/features/core_feature/user/controllers/user_section_controller.dart';

class CoreBinding extends Bindings {
  @override
  void dependencies() {
 
    // Get.lazyPut<Matchescontroller>(() => Matchescontroller());
    Get.put<UserController>(UserController());
    Get.lazyPut<UserSectionCtrl>(() => UserSectionCtrl());
    Get.lazyPut<CloudFunctionsService>(() => CloudFunctionsService());

  }
}
