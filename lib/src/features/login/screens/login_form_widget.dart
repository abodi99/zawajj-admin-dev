import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/common_widgets/buttons/primary_button.dart';
import 'package:zawajj/src/features/login/controllers/login_controller.dart';

import 'package:zawajj/src/utils/helper/helper_controller.dart';

class LoginFormWidget extends GetView<LoginController> {
  const LoginFormWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginController());
    return Form(
      key: controller.loginFormKey,
      child: Column(
        children: [
          TextFormField(
            controller: controller.email,
            decoration: InputDecoration(
              labelText: 'email'.tr,
              hintText: 'enterEmail'.tr,
            ),
            validator: (value) => Helper.validateEmail(value),
          ),
          const SizedBox(height: 20),
          Obx(
            () => TextFormField(
              controller: controller.password,
              obscureText: !controller.showPassword.value,
              decoration: InputDecoration(
                labelText: 'password'.tr,
                hintText: 'enterPassword'.tr,
                suffixIcon: IconButton(
                  icon: Icon(controller.showPassword.value
                      ? Icons.visibility
                      : Icons.visibility_off),
                  onPressed: () {
                    controller.showPassword.value =
                        !controller.showPassword.value;
                  },
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'passwordRequired'.tr;
                }
                return null;
              },
            ),
          ),
          const SizedBox(height: 20),
          Obx(
            () => TPrimaryButton(
              isLoading: controller.isLoading.value,
              text: 'login'.tr,
              onPressed:
                  controller.isLoading.value ? () {} : () => controller.login(),
            ),
          ),
          const SizedBox(height: 20),

          
        ],
      ),
    );
  }
}
