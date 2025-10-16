import 'package:cloud_functions/cloud_functions.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:zawajj/src/features/core_feature/user/models/private_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';

import '../admin_service.dart';
import '../model/admin.dart';
import 'admin_filter_controller.dart';

class AdminController extends GetxController {
  final AdminService _firestoreService = AdminService();
  final RxList<UserModel> users = <UserModel>[].obs;
  final Rx<AdminUserModel?> currentAdmin = Rx<AdminUserModel?>(null);

  final RxString searchField = ''.obs;
  final RxList<UserModel> searchedUsers = <UserModel>[].obs;
  final filteredUsers = <UserModel>[].obs;
  final logger = Logger();
  final loading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsers();
    loadCurrentAdmin();
  }

  void loadUsers() {
    _firestoreService.getAllUsers().listen((userList) {
      users.assignAll(userList);
      filteredUsers.assignAll(userList);
    });
  }

  UserModel? searchUsers(String id) {
    try {
      return users.firstWhere((user) => user.publicData.id == id);
    } catch (_) {
      return null;
    }
  }

  Stream<List<String>> getBlockedUsers() {
    return _firestoreService.getBlockedUsers().handleError((error) {
      logger.e('Failed to get blocked users: $error');
    }).map((userList) {
      return userList;
    });
  }

  Stream<List<PrivateUserData>> getAllDeletedUsers() {
    return _firestoreService.getAllDeletedUsers().handleError((error) {
      logger.e('Failed to get deleted users: $error');
    }).map((userList) {
      return userList;
    });
  }

  void applyFilters(AdminFilterOptions filterOptions) {
    filteredUsers.value = users.where(
      (user) {
        final matchesSearch = filterOptions.searchField.isEmpty ||
            user.privateData.fullName
                .toLowerCase()
                .contains(filterOptions.searchField.toLowerCase());
        final matchesAge =
            user.publicData.age >= filterOptions.ageRange.start &&
                user.publicData.age <= filterOptions.ageRange.end;
        final matchesReligion = filterOptions.religion == null ||
            user.publicData.religion == filterOptions.religion;
        final matchesNationality = filterOptions.nationality == null ||
            user.publicData.nationality == filterOptions.nationality;

        final matchGender = filterOptions.gender == null ||
            user.publicData.gender == filterOptions.gender;

        return matchesSearch &&
            matchesAge &&
            matchesReligion &&
            matchesNationality &&
            matchGender;
      },
    ).toList();
  }

  Future<void> loadCurrentAdmin() async {
    // Replace with actual admin ID retrieval logic
    String adminId = 'current_admin_id';
    currentAdmin.value = await _firestoreService.getAdminById(adminId);
  }

  Future<void> toggleUserBlockStatus(UserModel user) async {
    //await _firestoreService.updateUserStatus(user.id, !user.isBlocked);
  }

  Future<void> blockUser(UserModel user) async {
    loading.value = true;
    try {
      // Create an instance of FirebaseFunctions
      final HttpsCallable callable =
          FirebaseFunctions.instanceFor(region: 'europe-north1')
              .httpsCallable('blockUser');

      // Call the Cloud Function
      final HttpsCallableResult result = await callable.call(<String, dynamic>{
        'userId': user.publicData.id,
      });

      // Check the result
      if (result.data['success'] == true) {
        users.refresh();
        logger.i('User ${user.publicData.id} blocked successfully.');
      } else {
        logger.e(
            'Failed to block user ${user.publicData.id}: ${result.data['error']}');
      }
    } catch (e) {
      logger.e('Failed to block user ${user.publicData.id}: $e');
    } finally {
      loading.value = false;
      Get.back();
    }
  }

  Future<void> deleteUser(UserModel user) async {
    loading.value = true;
    try {
      // Create an instance of FirebaseFunctions
      final HttpsCallable callable =
          FirebaseFunctions.instanceFor(region: 'europe-north1')
              .httpsCallable('deleteUser');

      // Call the Cloud Function
      final HttpsCallableResult result = await callable.call(<String, dynamic>{
        'userId': user.publicData.id,
      });

      // Check the result
      if (result.data['success'] == true) {
        users.remove(user);
        filteredUsers.remove(user);
        logger.i('User ${user.publicData.id} deleted successfully.');
      } else {
        logger.e(
            'Failed to delete user ${user.publicData.id}: ${result.data['error']}');
      }
    } catch (e) {
      logger.e('Failed to delete user ${user.publicData.id}: $e');
    } finally {
      loading.value = false;
      Get.back();
    }
  }

  Future<void> removeBlockedUser(String personalnumber) async {
    try {
      await _firestoreService.removeBlockedUser(personalnumber);
      users.refresh();
      Get.snackbar('Success', 'User $personalnumber unblocked successfully.');
      logger.i('User $personalnumber unblocked successfully.');
    } catch (e) {
      Get.snackbar('Error', 'Failed to unblock user $personalnumber: $e');
      logger.e('Failed to unblock user $personalnumber: $e');
    }
  }
}
