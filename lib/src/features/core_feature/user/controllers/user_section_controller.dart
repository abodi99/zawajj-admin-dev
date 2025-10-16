import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:zawajj/src/features/core_feature/user/models/userInteractions_userModel.dart';
import 'package:zawajj/src/repository_/user_repository/user_repository.dart';

class UserSectionCtrl extends GetxController
    with StateMixin<UserInteractionData> {
  static UserSectionCtrl get instance => Get.find();

  final Logger _logger = Logger();

  @override
  void onInit() {
    super.onInit();
    _initUserInteractionsStream();
  }

  void _initUserInteractionsStream() {
    change(null, status: RxStatus.loading());

    userInteractionsStream().listen(
      (data) {
        if (data != null) {
          change(data, status: RxStatus.success());
        } else {
          change(null, status: RxStatus.empty());
        }
      },
      onError: (error) {
        _logger.e('Error in user interaction data stream: $error');
        change(null,
            status: RxStatus.error('Failed to load user interactions'));
      },
    );
  }

  Stream<UserInteractionData?> userInteractionsStream() {
    return UserRepository.to.loggedInUserInteractionDocumentStream
        .handleError((error) {
      _logger.e('Error in user interaction data stream: $error');
      throw error; // Propagate the error to be caught by the listener
    });
  }
}
