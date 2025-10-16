import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/common_widgets/form/form_divider_widget.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/sizes.dart';
import 'package:zawajj/src/features/login/screens/login_form_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.isDarkMode ? tSecondaryColor : tWhiteColor,
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(tDefaultSpace),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const SizedBox(
                  height: 20.0,
                ),
                Text('loginTitle'.tr,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: tPrimaryColor,
                        )),
                const Divider(
                  height: 80.0,
                ),
                const LoginFormWidget(),
                const TFormDividerWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
