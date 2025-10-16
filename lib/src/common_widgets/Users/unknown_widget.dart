import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/routing/routes.dart';

class UnknownRouteScreen extends StatelessWidget {
  const UnknownRouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 80, color: tPrimaryColor),
            const SizedBox(height: 20),
            Text(
              'Page Not Found'.tr,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: tPrimaryColor,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Get.offAllNamed(AppRoutes.login),
              child: Text('Back to login'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
