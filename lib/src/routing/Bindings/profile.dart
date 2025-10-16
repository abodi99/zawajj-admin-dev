import 'package:get/get.dart';

import 'package:zawajj/src/repository_/authentication_repository/authentication_repository.dart';
import 'package:zawajj/src/repository_/user_repository/user_repository.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserRepository());
    Get.lazyPut(() => AuthenticationRepository(), fenix: true);

  }
}
