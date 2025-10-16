import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/features/admin_feature/admin_service.dart'; // ignore: avoid_escaping_inner_quotes
import 'package:zawajj/src/features/admin_feature/model/admin.dart'; // ignore: avoid_escaping_inner_quotes
import 'package:zawajj/src/routing/routes.dart';
import 'package:zawajj/src/utils/helper/helper_controller.dart'; // ignore: avoid_escaping_inner_quotes

class AuthenticationRepository extends GetxController {
  final Rx<AdminUserModel?> currentAdmin = Rx<AdminUserModel?>(null);
  final AdminService adminService = AdminService();

  static AuthenticationRepository get to => Get.find();
  
  final FirebaseAuth auth = FirebaseAuth.instance;
  final Rx<User?> _firebaseUser = Rx<User?>(null); // Initialize immediately

  /// Variables
  User? get firebaseUser => _firebaseUser.value;

  set firebaseUser(User? value) => _firebaseUser.value = value;

  void clearFirebaseUser() => _firebaseUser.value = null;

  @override
  void onInit() {
    super.onInit();
    _initFirebaseUser();
  }

  void _initFirebaseUser() {
    // Set initial value
    _firebaseUser.value = auth.currentUser;

    // Bind to auth state changes
    _firebaseUser.bindStream(auth.authStateChanges());

    // Setup listener for navigation
    ever(_firebaseUser, (User? user) {
      if (!Get.isRegistered<GetMaterialController>()) {
        return; // Skip navigation if GetX isn't ready
      }
      setInitialScreen(user);
    });

  }

  void setInitialScreen(User? user) async {
    try {
      
        currentAdmin.value = await adminService.getAdminById(user!.uid);
        if (currentAdmin.value != null) {

          await Get.offAllNamed(AppRoutes.adminDashboard);
        } 
        else {
          // If the user is not authenticated, navigate to the login screen
          await Get.offAllNamed(AppRoutes.login);
        }
      
    } catch (e) {
      debugPrint('Error handling auth state change: $e');
    }
  }

  /// [EmailAuthentication] - LOGIN
  Future<bool> loginWithEmailAndPassword(String email, String password) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: password);
      // If login is successful, run the following code
      AuthenticationRepository.to
          .setInitialScreen(AuthenticationRepository.to.firebaseUser);

      return true;
    } catch (e) {
      Helper.errorSnackBar(
        title: 'loginFailedTitle'.tr,
        message: 'loginFailedMessage'.tr,
      );
      return false;
    }
  }



  /// [SignOutUser] - Valid for any authentication.
  Future<void> signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
    } on FirebaseAuthException catch (e) {
      throw e.message!;
    } on FormatException catch (e) {
      throw e.message;
    } catch (e) {
      // ignore: avoid_print
      print(e);

      throw 'Unable to logout. Try again.';
    }
  }

  


}
