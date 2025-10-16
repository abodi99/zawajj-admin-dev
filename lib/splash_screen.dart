import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/repository_/authentication_repository/authentication_repository.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      AuthenticationRepository.to
          .setInitialScreen(AuthenticationRepository.to.firebaseUser);
    });

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor:
                  AlwaysStoppedAnimation<Color>(tPrimaryColor.withValues()),
            ),
            const SizedBox(height: 20),
            Text(
              'loading'.tr,
              style: const TextStyle(
                fontSize: 20,
                color: tPrimaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
