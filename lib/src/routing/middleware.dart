import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/repository_/authentication_repository/authentication_repository.dart';
import 'package:zawajj/src/routing/routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authRepo = AuthenticationRepository.to;
    
     // Exclude login route from authentication check
    if (route == AppRoutes.login) return null;
    
    // Redirect to login if not authenticated
    if (authRepo.firebaseUser == null) {
      return const RouteSettings(name: AppRoutes.login);
    }

    return null;
  }
}