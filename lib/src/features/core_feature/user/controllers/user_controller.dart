import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:zawajj/src/constants/database_field_names.dart';
import 'package:zawajj/src/features/core_feature/user/models/userInteractions_userModel.dart';
import 'package:zawajj/src/repository_/user_repository/user_repository.dart';

class UserController extends GetxController
    with StateMixin<UserInteractionData> {
  static UserController get to => Get.find();

  final Logger _logger = Logger();
  final _firestore = FirebaseFirestore.instance;

  final Rx<UserInteractionData?> userInteractions =
      Rx<UserInteractionData?>(null);

  @override
  Future<void> onInit() async {
    super.onInit();
    fetchUserInteractions();
  }

  void fetchUserInteractions() {
    change(null, status: RxStatus.loading());

    getUserInteractionsStream(UserRepository.to.loggedInUserDocumentID).listen(
      (data) {
        if (data != null) {
          change(data, status: RxStatus.success());
        } else {
          change(null, status: RxStatus.empty());
        }
      },
      onError: (error) {
        change(null,
            status: RxStatus.error('Failed to load user interactions'));
      },
    );
  }

  Stream<UserInteractionData?> getUserInteractionsStream(String userId) {
    return _firestore
        .collection(AppDbFields.users)
        .doc(userId)
        .collection(AppDbFields.interactionData)
        .doc(AppDbFields.data)
        .snapshots()
        .map((snapshot) {
      final data = snapshot.data();

      return data != null
          ? UserInteractionData.fromMap(snapshot.data()!)
          : null;
    }).handleError((error) {
      _logger.e('Error in user interaction data stream: $error');
    });
  }
}
