import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/admin_feature/model/match_Model.dart';
import 'package:zawajj/src/features/admin_feature/model/time_slot_model.dart';
import 'package:zawajj/src/utils/helper/helper_controller.dart';

class AdminMatchesController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  RxList<MatchModel> matches = <MatchModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _firestore.collection('Matches').snapshots().listen((snapshot) {
      matches.value =
          snapshot.docs.map((doc) => MatchModel.fromFirestore(doc)).toList();
    });
  }

  // Function to call the endMatch cloud function
  Future<void> endMatch(String matchId) async {
    try {
      isLoading.value = true;
      final HttpsCallable callable =
          FirebaseFunctions.instanceFor(region: 'europe-north1')
              .httpsCallable('endMatch');
      await callable.call(<String, dynamic>{
        'matchId': matchId,
      });
      Get.snackbar('Success', 'Match ended successfully',
          snackPosition: SnackPosition.TOP);
    } catch (e) {
      Get.snackbar('Error', 'Failed to end match: $e',
          snackPosition: SnackPosition.TOP);
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  // Function to edit the note in the matches for a specific id
  Future<void> editMatchNote(String matchId, String newNote) async {
    try {
      isLoading.value = true;
      await _firestore
          .collection('Matches')
          .doc(matchId)
          .update({'notes': newNote});
      Get.snackbar('Success', 'Match note updated successfully',
          snackPosition: SnackPosition.TOP);
    } catch (e) {
      Get.snackbar('Error', 'Failed to update match note: $e',
          snackPosition: SnackPosition.TOP);
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  // Function to call the deleteMatch cloud function
  Future<void> deleteMatch(String matchId) async {
    try {
      isLoading.value = true;
      final HttpsCallable callable =
          FirebaseFunctions.instanceFor(region: 'europe-north1')
              .httpsCallable('deleteMatch');
      await callable.call(<String, dynamic>{
        'matchId': matchId,
      });
      Helper.modernSnackBar(
          title: "Success", message: "Match deleted successfully");

      Get.back();
    } catch (e) {
      Helper.errorSnackBar(title: "Error", message: "Failed to delete match");

      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  // Function to change the match status
  Future<void> changeMatchStatus(String matchId, MatchStatus newStatus) async {
    try {
      isLoading.value = true;
      await _firestore
          .collection('Matches')
          .doc(matchId)
          .update({'matchStatus': newStatus.index});
      Get.snackbar('Success', 'Match status updated successfully',
          snackPosition: SnackPosition.TOP);
    } catch (e) {
      Get.snackbar('Error', 'Failed to update match status: $e',
          snackPosition: SnackPosition.TOP);
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addTimeSlot(String matchId, TimeSlot timeSlot) async {
    try {
      final match = matches.firstWhere((m) => m.id == matchId);
      final updatedTimeSlots = [...match.timeSlots, timeSlot];

      await _firestore.collection('Matches').doc(matchId).update({
        'timeSlots': updatedTimeSlots.map((slot) => slot.toJson()).toList()
      });

      final updatedMatch = match.copyWith(timeSlots: updatedTimeSlots);
      final index = matches.indexWhere((m) => m.id == matchId);
      matches[index] = updatedMatch;
      update();

      Get.snackbar(
        'Success',
        'Time slot added successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error adding time slot: $e');
      Get.snackbar(
        'Error',
        'Failed to add time slot',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> deleteTimeSlot(String matchId, String timeSlotId) async {
    try {
      final match = matches.firstWhere((m) => m.id == matchId);
      final updatedTimeSlots =
          match.timeSlots.where((slot) => slot.id != timeSlotId).toList();

      await _firestore.collection('Matches').doc(matchId).update({
        'timeSlots': updatedTimeSlots.map((slot) => slot.toJson()).toList()
      });

      final updatedMatch = match.copyWith(timeSlots: updatedTimeSlots);
      final index = matches.indexWhere((m) => m.id == matchId);
      matches[index] = updatedMatch;
      update();

      Get.snackbar(
        'Success',
        'Time slot deleted successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error deleting time slot: $e');
      Get.snackbar(
        'Error',
        'Failed to delete time slot',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> updateTimeSlotResponse(
      String matchId, String timeSlotId, String userId, bool response) async {
    try {
      final match = matches.firstWhere((m) => m.id == matchId);
      final timeSlotIndex =
          match.timeSlots.indexWhere((slot) => slot.id == timeSlotId);

      if (timeSlotIndex == -1) return;

      final timeSlot = match.timeSlots[timeSlotIndex];
      final updatedResponses = [...timeSlot.responses];
      final responseIndex =
          updatedResponses.indexWhere((r) => r.userId == userId);

      if (responseIndex != -1) {
        updatedResponses[responseIndex] = TimeSlotResponse(
          userId: userId,
          response: response,
          respondedAt: DateTime.now(),
        );
      } else {
        updatedResponses.add(TimeSlotResponse(
          userId: userId,
          response: response,
          respondedAt: DateTime.now(),
        ));
      }

      final updatedTimeSlot = TimeSlot(
        id: timeSlot.id,
        date: timeSlot.date,
        startTime: timeSlot.startTime,
        endTime: timeSlot.endTime,
        responses: updatedResponses,
      );

      final updatedTimeSlots = [...match.timeSlots];
      updatedTimeSlots[timeSlotIndex] = updatedTimeSlot;

      await _firestore.collection('Matches').doc(matchId).update({
        'timeSlots': updatedTimeSlots.map((slot) => slot.toJson()).toList()
      });

      final updatedMatch = match.copyWith(timeSlots: updatedTimeSlots);
      final index = matches.indexWhere((m) => m.id == matchId);
      matches[index] = updatedMatch;
      update();

      Get.snackbar(
        'Success',
        'Response updated successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      print('Error updating time slot response: $e');
      Get.snackbar(
        'Error',
        'Failed to update response',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<Map<String, dynamic>> sendNotificationToUsers({
    required String user1Email,
    required String user1Phone,
    required String user1Name,
    required String user2Email,
    required String user2Phone,
    required String user2Name,
    required String subject,
    required String message,
  }) async {
    try {
      final functions = FirebaseFunctions.instanceFor(region: 'europe-north1');

      final result = await functions.httpsCallable('sendNotification').call({
        'users': [
          {
            'email': user1Email,
            'phone': user1Phone,
          },
          {
            'email': user2Email,
            'phone': user2Phone,
          },
        ],
        'content': message,
        'subject': subject,
      });

      final response = result.data as Map<String, dynamic>;
      if (response['success'] == true) {
        final successes = (response['message']['successes'] as List).join('\n');
        final errors = (response['message']['errors'] as List).join('\n');
        return {
          'success': true,
          'successes': successes,
          'errors': errors,
        };
      } else {
        throw Exception('Failed to send notifications');
      }
    } catch (e) {
      return {
        'success': false,
        'successes': '',
        'errors': e.toString(),
      };
    }
  }
}
