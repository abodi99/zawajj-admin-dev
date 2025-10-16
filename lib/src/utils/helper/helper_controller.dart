import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/sizes.dart';

class Helper extends GetxController {
  /* -- ============= VALIDATIONS ================ -- */

  static String? validateEmail(value) {
    if (value == null || value.isEmpty) return "tEmailCannotEmpty".tr;
    if (!GetUtils.isEmail(value)) return "tInvalidEmailFormat".tr;
    return null;
  }

  static String? validatePassword(value) {
    if (value == null || value.isEmpty) return 'passwordRequired'.tr;

    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~%^&*()\-_=+\[\]{};:\",<.>/?\\|]).{8,}$';
    RegExp regex = RegExp(pattern);
    if (!regex.hasMatch(value)) {
      return 'passwordComplexity'.tr;
    }
    return null;
  }

  static String? validatePhone(value) {
    if (value == null || value.isEmpty) return 'validatePhoneEmpty'.tr;
    if (value.length != 12) return 'validatePhoneLength'.tr;
    String pattern = r'^\+467[0-9]{8}$';
    RegExp regex = RegExp(pattern);
    if (!regex.hasMatch(value)) {
      return 'validatePhonePattern'.tr;
    }
    return null;
  }

  static String? validateJob(value) {
    if (value == null || value.isEmpty) return 'validateJobEmpty'.tr;
    if (value.length < 2) return 'validateJobShort'.tr;
    if (value.length > 30) return 'validateJobLong'.tr;
    return null;
  }

  /* -- ============= SNACK-BARS ================ -- */

  static successSnackBar({required title, message}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: tWhiteColor,
      backgroundColor: tPrimaryColor,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 6),
      margin: const EdgeInsets.all(tDefaultSpace - 10),
      icon: const Icon(LineAwesomeIcons.check_circle, color: tWhiteColor),
    );
  }

  static warningSnackBar({required title, message}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: tWhiteColor,
      backgroundColor: Colors.orange,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 6),
      margin: const EdgeInsets.all(tDefaultSpace - 10),
      icon: const Icon(LineAwesomeIcons.exclamation_circle_solid,
          color: tWhiteColor),
    );
  }

  static errorSnackBar({required title, message}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      shouldIconPulse: true,
      colorText: tWhiteColor,
      backgroundColor: Colors.red.shade600,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 6),
      margin: const EdgeInsets.all(tDefaultSpace - 10),
      icon: const Icon(LineAwesomeIcons.times_circle, color: tWhiteColor),
    );
  }

  static modernSnackBar({required title, message}) {
    Get.snackbar(
      title,
      message,
      isDismissible: true,
      colorText: tWhiteColor,
      backgroundColor: Colors.blueGrey,
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 5),
      margin: const EdgeInsets.all(tDefaultSpace - 10),
    );
  }
}
