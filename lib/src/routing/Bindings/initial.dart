import 'package:get/get.dart';
import 'package:zawajj/src/features/core_feature/user/controllers/Cloud_functions_service.dart';
import 'package:zawajj/src/features/core_feature/user/controllers/user_controller.dart';
import 'package:zawajj/src/features/core_feature/user/controllers/user_section_controller.dart';
import 'package:zawajj/src/repository_/authentication_repository/authentication_repository.dart';
import 'package:zawajj/src/repository_/user_repository/user_repository.dart';

class InitialBindings extends Bindings {
  @override
  void dependencies() {
    // Core repositories
    Get.put<AuthenticationRepository>(AuthenticationRepository(),
        permanent: true);
    Get.put<UserRepository>(UserRepository(), permanent: true);

    // Core controllers
    Get.put<UserController>(UserController(), permanent: true);

    Get.put<CloudFunctionsService>(CloudFunctionsService());
    Get.put<UserSectionCtrl>(UserSectionCtrl());



    // Inject additional global services here
  }
}
