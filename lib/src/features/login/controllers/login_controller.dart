import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/repository_/authentication_repository/authentication_repository.dart';
import 'package:zawajj/src/utils/helper/helper_controller.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  /// TextField Controllers to get data from TextFields
  final showPassword = false.obs;
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  /// Loader
  final isLoading = false.obs;

  /// [EmailAndPasswordLogin]
  Future<void> login() async {
    try {
      isLoading.value = true;
      if (!loginFormKey.currentState!.validate()) {
        isLoading.value = false;
        return;
      }

      await AuthenticationRepository.to
          .loginWithEmailAndPassword(email.text.trim(), password.text.trim());

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      Helper.errorSnackBar(title: "tOhSnap".tr, message: e.toString());
    }
  }
}
