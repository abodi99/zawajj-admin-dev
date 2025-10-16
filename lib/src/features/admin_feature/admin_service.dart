import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:logging/logging.dart';
import 'package:zawajj/src/constants/database_field_names.dart';
import 'package:zawajj/src/features/core_feature/user/models/private_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';

import 'model/admin.dart';

class AdminService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final Logger _logger = Logger('AdminService');
  static AdminService get to => Get.find<AdminService>();

  Future<void> updateUserStatus(String userId, bool isBlocked) async {
    _logger.info(
        'Updating user status for userId: $userId to isBlocked: $isBlocked');
    try {
      await _firestore
          .collection('Users')
          .doc(userId)
          .update({'isBlocked': isBlocked});
      _logger.info('User status updated successfully for userId: $userId');
    } catch (e) {
      _logger.severe('Error updating user status for userId: $userId', e);
    }
  }

  Future<AdminUserModel?> getAdminById(String adminId) async {
    _logger.info('Fetching admin by adminId: $adminId');
    try {
      DocumentSnapshot doc =
          await _firestore.collection('Admins').doc(adminId).get();
      if (doc.exists) {
        _logger.info('Admin found for adminId: $adminId');
        return AdminUserModel.fromJson(doc.data() as Map<String, dynamic>);
      } else {
        _logger.warning('No admin found for adminId: $adminId');
      }
    } catch (e) {
      _logger.severe('Error fetching admin by adminId: $adminId', e);
    }
    return null;
  }

  Future<void> addBlockedUser(String userId, String personalNumber) async {
    _logger.info(
        'Adding blocked user with userId: $userId and personalNumber: $personalNumber');
    try {
      await FirebaseFirestore.instance
          .collection('BlockedUsers')
          .doc(personalNumber)
          .set({
        'blockedAt': FieldValue.serverTimestamp(),
      });
      _logger.info('Blocked user added successfully for userId: $userId');
    } catch (e) {
      _logger.severe('Error adding blocked user for userId: $userId', e);
    }
  }

  Future<void> deleteUser(String userId) async {
    _logger.info('Deleting user with userId: $userId');
    try {
      UserModel? userModel = await UserModel.fromFirestoreAsync(userId);
      if (userModel != null) {
        await _firestore
            .collection('DeletedUsers')
            .doc(userId)
            .set(userModel.toMap());
        //await _firestore.collection('Users').doc(userId).delete();
        _logger.info(
            'User moved to DeletedUsers and deleted successfully for userId: $userId');
      } else {
        _logger.warning('No user found for userId: $userId');
      }
    } catch (e) {
      _logger.severe('Error deleting user for userId: $userId', e);
    }
  }

  Stream<List<UserModel>> getAllUsers() {
    _logger.info('Fetching all users as stream');
    return _firestore
        .collection('Users')
        .snapshots()
        .asyncMap((querySnapshot) async {
      List<Future<UserModel?>> userFutures = querySnapshot.docs
          .map((doc) async => await UserModel.fromFirestoreAsync(doc.id))
          .toList();

      List<UserModel> users = (await Future.wait(userFutures))
          .where((user) => user != null)
          .cast<UserModel>()
          .toList();

      _logger.info('Fetched ${users.length} users successfully');
      return users;
    }).handleError((e) {
      _logger.severe('Error fetching all users as stream', e);
    });
  }

  Stream<List<String>> getBlockedUsers() {
    _logger.info('Fetching all blocked users as stream');
    return _firestore
        .collection('BlockedUsers')
        .snapshots()
        .map((querySnapshot) {
      List<String> blockedUsers =
          querySnapshot.docs.map((doc) => doc.id).toList();
      _logger.info('Fetched ${blockedUsers.length} blocked users successfully');
      return blockedUsers;
    }).handleError((e) {
      _logger.severe('Error fetching all blocked users as stream', e);
    });
  }

  Stream<List<PrivateUserData>> getAllDeletedUsers() {
    _logger.info('Fetching all deleted users as stream');
    return _firestore
        .collection('DeletedUsers')
        .snapshots()
        .map((querySnapshot) {
      List<PrivateUserData> users = querySnapshot.docs
          .map((doc) => UserModel.extractPrivateData(doc.data()))
          .toList();

      _logger.info('Fetched ${users.length} deleted users successfully');
      return users;
    }).handleError((e) {
      _logger.severe('Error fetching all deleted users as stream', e);
    });
  }

  Future<Map<String, dynamic>> getStatistics() async {
    _logger.info('Fetching statistics');
    try {
      int maleCount = 0;
      int femaleCount = 0;
      int totalUsersCount = 0;
      int matchesCount = 0;
      int blockedUsersCount = 0;
      int deletedUsersCount = 0;
      int pendingMatchesCount = 0;
      int bookedMatchesCount = 0;
      int acceptedMatchesCount = 0;
      int endedMatchesCount = 0;

      // Fetch male and female counts
      QuerySnapshot usersSnapshot = await _firestore.collection('Users').get();
      totalUsersCount = usersSnapshot.size;
      for (var doc in usersSnapshot.docs) {
        final publicDataDoc = await _firestore
            .collection('Users')
            .doc(doc.id)
            .collection(AppDbFields.publicData)
            .doc(AppDbFields.data)
            .get();

        if (publicDataDoc.exists) {
          final publicData = publicDataDoc.data() as Map<String, dynamic>;
          if (publicData.containsKey('gender')) {
            int gender = publicData['gender'] as int;
            if (gender == 0) {
              maleCount++;
            } else if (gender == 1) {
              femaleCount++;
            }
          } else {
            _logger.warning(
                'Document ${doc.id} is missing the gender field in publicData');
          }
        } else {
          _logger.warning('Document ${doc.id} is missing the publicData field');
        }
      }

      // Fetch deleted users count
      QuerySnapshot deletedUsersSnapshot =
          await _firestore.collection('DeletedUsers').get();
      deletedUsersCount = deletedUsersSnapshot.size;

      // Fetch matches count and match statuses
      QuerySnapshot matchesSnapshot =
          await _firestore.collection('Matches').get();
      matchesCount = matchesSnapshot.size;
      for (var doc in matchesSnapshot.docs) {
        final matchData = doc.data() as Map<String, dynamic>;
        if (matchData.containsKey('matchStatus')) {
          int matchStatus = matchData['matchStatus'] as int;
          switch (matchStatus) {
            case 0:
              pendingMatchesCount++;
              break;
            case 1:
              bookedMatchesCount++;
              break;
            case 2:
              acceptedMatchesCount++;
              break;
            case 3:
              endedMatchesCount++;
              break;
            default:
              _logger.warning(
                  'Document ${doc.id} has an unknown matchStatus: $matchStatus');
          }
        } else {
          _logger
              .warning('Document ${doc.id} is missing the matchStatus field');
        }
      }

      // Fetch blocked users count
      QuerySnapshot blockedUsersSnapshot =
          await _firestore.collection('BlockedUsers').get();
      blockedUsersCount = blockedUsersSnapshot.size;
      return {
        'maleCount': maleCount,
        'femaleCount': femaleCount,
        'totalUsersCount': totalUsersCount,
        'matchesCount': matchesCount,
        'blockedUsersCount': blockedUsersCount,
        'deletedUsersCount': deletedUsersCount,
        'pendingMatchesCount': pendingMatchesCount,
        'bookedMatchesCount': bookedMatchesCount,
        'acceptedMatchesCount': acceptedMatchesCount,
        'endedMatchesCount': endedMatchesCount,
      };
    } catch (e) {
      _logger.severe('Error fetching statistics', e);
      return {};
    }
  }

  Future<void> removeBlockedUser(String personalNumber) async {
    _logger.info('Removing blocked user with personalNumber: $personalNumber');
    try {
      await _firestore.collection('BlockedUsers').doc(personalNumber).delete();
      _logger.info(
          'Blocked user removed successfully for personalNumber: $personalNumber');
    } catch (e) {
      _logger.severe(
          'Error removing blocked user for personalNumber: $personalNumber', e);
    }
  }
}
