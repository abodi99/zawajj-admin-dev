import 'package:cloud_functions/cloud_functions.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/core_feature/user/models/private_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/public_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/userInteractions_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';
import 'package:zawajj/src/utils/helper/helper_controller.dart';

class AdminAddUserController extends GetxController {
  var name = ''.obs;
  var email = ''.obs;
  var phone = ''.obs;
  var password = ''.obs;
  var age = 18.obs;
  var personalNumber = ''.obs;
  var maritalStatus = MaritalStatus.Single.obs;
  var kids = 0.obs;
  var origin = Origin.Vanuatu.obs;
  var originFlag = ''.obs;
  var languageList = Language.values.obs;
  var motherTongue = Language.english.obs;
  var county = SwedishCounties.Stockholm.obs;
  var education = Education.Bachelor.obs;
  var job = ''.obs;
  var height = 160.0.obs;
  var muslim = Religion.Sunni.obs;
  var gender = Gender.male.obs;
  var hijab = Rxn<bool>();
  var prayer = false.obs;
  var fasting = false.obs;
  var alcohol = false.obs;
  var smoking = false.obs;
  var showPassword = false.obs;
  var userBio = ''.obs;
  var aboutPartner = ''.obs;
  final isLoading = false.obs;

  Future<void> createUserAndSignIn() async {
    try {
      isLoading.value = true;

      if (!validateForm()) {
        return;
      }

      // Prepare user model
      final user = createUserModel('');

      // Call the Cloud Function
      HttpsCallable callable =
          FirebaseFunctions.instanceFor(region: "europe-north1")
              .httpsCallable('createUser');
      final response = await callable.call({
        'email': email.value,
        'password': password.value,
        'userModel': user.toMap(),
      });

      if (response.data['success']) {
        Get.snackbar(
          "Success",
          "User created successfully",
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 3),
        );
      } else {
        throw response.data['message'];
      }
    } catch (e) {

      Get.snackbar(
        "Error",
        "Error creating user:",
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }

  bool validateForm() {
    if (name.value.isEmpty) {
      Helper.errorSnackBar(
          title: 'Validation Error', message: 'name is required');
      return false;
    }
    if (email.value.isEmpty || Helper.validateEmail(email.value) != null) {
      Helper.errorSnackBar(
          title: 'Validation Error', message: 'Valid email is required');
      return false;
    }
    if (password.value.isEmpty ||
        Helper.validatePassword(password.value) != null) {
      Helper.errorSnackBar(
          title: 'Validation Error', message: 'Valid password is required');
      return false;
    }
    if (age.value < 17) {
      Helper.errorSnackBar(
          title: 'Validation Error', message: 'Age is required');
      return false;
    }
    if (job.value.isEmpty) {
      Helper.errorSnackBar(
          title: 'Validation Error', message: 'Job is required');
      return false;
    }
    if (phone.value.isEmpty) {
      Helper.errorSnackBar(
          title: 'Validation Error', message: 'Phone number is required');
      return false;
    }
    if (personalNumber.value.isEmpty) {
      Helper.errorSnackBar(
          title: 'Validation Error', message: 'Personal number is required');
      return false;
    }
    // Add more validations as needed
    return true;
  }

  UserModel createUserModel(String uid) {
    final publicData = PublicUserData(
      id: uid,
      age: age.value,
      height: height.value,
      kids: kids.value,
      gender: gender.value,
      maritalStatus: maritalStatus.value,
      nationality: origin.value,
      prayer: prayer.value,
      fasting: fasting.value,
      alcohol: alcohol.value,
      smoking: smoking.value,
      hijab: gender.value == Gender.male ? null : hijab.value,
      education: education.value,
      userJobTitle: job.value,
      userBio: userBio.value,
      aboutPartner: aboutPartner.value,
      motherTongue: motherTongue.value,
      county: county.value,
      religion: muslim.value,
    );

    final privateData = PrivateUserData(
      deviceToken: "",
      fullName: name.value,
      email: email.value,
      phoneNo: phone.value,
      personalNumber: personalNumber.value,
      userStatus: UserStatus.active,
      userBankIdVerified: false,
      userPhoneVerified: false,
      userRegDate: DateTime.now().toUtc(),
      userLastLogin: DateTime.now().toUtc(),
      ipAddress: '',
    );

    final interactionData = UserInteractionData(
      sentLikes: [],
      receivedLikes: [],
      pastMatches: [],
      currentMatchId: "",
    );

    return UserModel(
      userId: uid,
      publicData: publicData,
      privateData: privateData,
      interactionData: interactionData,
    );
  }
}
