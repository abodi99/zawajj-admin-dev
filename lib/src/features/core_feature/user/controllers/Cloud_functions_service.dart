import 'package:cloud_functions/cloud_functions.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

class CloudFunctionsService {
  final Logger _logger = Logger();

  static const String _successMessage = 'Success';
  static const String _errorMessage = 'Error';
  static const String _unexpectedErrorMessage = 'An unexpected error occurred';
  final loading = false.obs;

  static CloudFunctionsService get to => Get.find();

  Future<void> callCloudFunction(
      String functionName, String targetUserId, String successMessage) async {
    try {
      _logger
          .i('Calling $functionName function with targetUserId: $targetUserId');
      final result =
          await FirebaseFunctions.instanceFor(region: 'europe-north1')
              .httpsCallable(functionName)
              .call({'targetUserId': targetUserId});

      _logger.i('Function result: ${result.data}');

      if (result.data['success']) {
        Get.snackbar(_successMessage, successMessage);
      } else {
        Get.snackbar(_errorMessage,
            result.data['message'] ?? 'Failed to $functionName user');
      }
    } catch (error) {
      _logger.e('Error in $functionName: $error');
      if (error is FirebaseFunctionsException) {
        _logger.e('Error Code: ${error.code}');
        _logger.e('Error Details: ${error.details}');
        _logger.e('Error Message: ${error.message}');
        Get.snackbar(_errorMessage, error.message ?? _unexpectedErrorMessage);
      } else {
        Get.snackbar(_errorMessage, _unexpectedErrorMessage);
      }
    }
  }

  Future<void> confirmMatch(String matchedUserId) async {
    loading.value = true;

    try {
      final callable = FirebaseFunctions.instanceFor(region: 'europe-north1')
          .httpsCallable('confirmMatchAndNotify');
      final result = await callable.call({
        'matchedUserId': matchedUserId,
      });

      if (result.data['success']) {
        Get.snackbar(
          'Success',
          'Match confirmed successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.snackBarTheme.backgroundColor,
          colorText: Get.theme.snackBarTheme.actionTextColor,
        );
      } else {
        Get.snackbar(
          'Error',
          'Failed to confirm match: ${result.data['message']}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.cardColor,
          colorText: Get.theme.snackBarTheme.actionTextColor,
        );
      }
    } on FirebaseFunctionsException catch (e) {
      Get.snackbar(
        'Error',
        'Firebase error: ${e.message}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.cardColor,
        colorText: Get.theme.snackBarTheme.actionTextColor,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'An unexpected error occurred: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.cardColor,
        colorText: Get.theme.snackBarTheme.actionTextColor,
      );
    } finally {
      loading.value = false;
    }
  }

  Future<void> rejectReceivedLike(String targetUserId) async {
    loading.value = true;

    try {
      final HttpsCallable callable =
          FirebaseFunctions.instanceFor(region: 'europe-north1')
              .httpsCallable('rejectReceivedLike');
      final response = await callable.call(<String, dynamic>{
        'targetUserId': targetUserId,
      });

      if (response.data['success'] == true) {
        _logger.i('Received like rejected successfully.');
      } else {
        _logger
            .e('Failed to reject received like: ${response.data['message']}');
      }
    } catch (e) {
      _logger.e('Error calling rejectReceivedLike cloud function: $e');
    } finally {
      loading.value = false;
    }
  }

  Future<void> likeUser(String targetUserId) async {
    loading.value = true;
    _logger.i('Target user ID: $targetUserId');
    await callCloudFunction(
        'likeUser', targetUserId, 'User liked successfully');
    loading.value = false;
  }

  Future<void> unlikeUser(String targetUserId) async {
    loading.value = true;
    await callCloudFunction(
        'unlikeUser', targetUserId, 'User unliked successfully');
    loading.value = false;
  }
}
