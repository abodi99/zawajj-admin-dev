import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/admin_feature/controller/admin_controller.dart';
import 'package:zawajj/src/features/admin_feature/controller/matches_controller.dart';
import 'package:zawajj/src/features/admin_feature/screens/admin_match.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';

import 'admin_all_users_screen.dart';

class AdminUserDetailScreen extends GetView<AdminController> {
  final UserModel user;

  const AdminUserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    Get.put(AdminMatchesController());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          user.privateData.fullName,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Obx(() {
        return ListView(
          children: [
            const SizedBox(height: 16),
            controller.loading.value
                ? const Center(
                    child: CircularProgressIndicator(color: tPrimaryColor))
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: Get.height *
                            0.07, // Set a fixed height for the button
                        width: Get.width * 0.3,
                        child: TextButton.icon(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('confirm_block'.tr),
                                  content: Text('are_you_sure_block'.tr),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.red,
                                      ),
                                      child: Text('cancel'.tr),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        controller.blockUser(user);
                                        Navigator.of(context).pop();
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.green,
                                      ),
                                      child: Text('block'.tr),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: const Icon(Icons.block, color: Colors.orange),
                          label: Text(
                            'block'.tr,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20), // Space between buttons
                      SizedBox(
                        height: Get.height *
                            0.07, // Set a fixed height for the button
                        width: Get.width * 0.3,
                        child: TextButton.icon(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.purple,
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text('confirm_delete'.tr),
                                  content: Text('are_you_sure_delete'.tr),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.red,
                                      ),
                                      child: Text('cancel'.tr),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        controller.deleteUser(user);
                                        Navigator.of(context).pop();
                                      },
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.green,
                                      ),
                                      child: Text('delete'.tr),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: const Icon(Icons.delete, color: Colors.red),
                          label: Text('delete'.tr,
                              style: const TextStyle(color: Colors.red)),
                        ),
                      ),
                    ],
                  ),
            const SizedBox(height: 16),
            Column(
              children: [
                Visibility(
                  visible: user.interactionData.currentMatchId.isNotEmpty,
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: TextButton.icon(
                            style: ElevatedButton.styleFrom(
                              foregroundColor: Colors.green,
                            ),
                            onPressed: () {
                              Get.to(() => MatchScreen(
                                    matchId:
                                        user.interactionData.currentMatchId,
                                  ));
                            },
                            icon: const Icon(Icons.arrow_forward,
                                color: Colors.green),
                            label: Text('matching'.tr),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Visibility(
                  visible: user.interactionData.currentMatchId.isEmpty,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Align(
                            alignment: Alignment.center,
                            child: Text(
                              "no_match".tr,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            UserProfileSection(
              title: 'personal_details'.tr,
              children: [
                UserProfileDetail(
                  icon: Icons.person,
                  label: 'gender'.tr,
                  value: user.publicData.gender.translated,
                ),
                UserProfileDetail(
                  icon: Icons.cake,
                  label: 'date_of_birth'.tr,
                  value: user.publicData.age.toString(),
                ),
                UserProfileDetail(
                  icon: Icons.height,
                  label: 'height'.tr,
                  value: user.publicData.height.round().toString(),
                ),
                UserProfileDetail(
                  icon: Icons.bar_chart_rounded,
                  label: 'personalNumber'.tr,
                  value:
                      '${user.privateData.personalNumber.substring(0, user.privateData.personalNumber.length - 4)}-${user.privateData.personalNumber.substring(user.privateData.personalNumber.length - 4)}',
                ),
                UserProfileDetail(
                  icon: Icons.bar_chart_rounded,
                  label: 'email'.tr,
                  value: user.privateData.email,
                ),
                UserProfileDetail(
                  icon: Icons.phone,
                  label: 'phone'.tr,
                  value: user.privateData.phoneNo,
                ),
              ],
            ),
            const SizedBox(height: 16),
            UserProfileSection(
              title: 'religious_preferences'.tr,
              children: [
                UserProfileDetail(
                  icon: Icons.monochrome_photos,
                  label: 'muslim'.tr,
                  value: user.publicData.religion.translated,
                ),
                UserProfileDetail(
                  icon: Icons.party_mode_sharp,
                  label: 'prayer'.tr,
                  value: user.publicData.prayer ? 'yes'.tr : 'no'.tr,
                ),
                UserProfileDetail(
                  icon: Icons.food_bank,
                  label: 'fasting'.tr,
                  value: user.publicData.fasting ? 'yes'.tr : 'no'.tr,
                ),
                UserProfileDetail(
                  icon: Icons.local_drink,
                  label: 'alcohol'.tr,
                  value: user.publicData.alcohol ? 'yes'.tr : 'no'.tr,
                ),
                UserProfileDetail(
                  icon: Icons.smoking_rooms,
                  label: 'smoking'.tr,
                  value: user.publicData.smoking ? 'yes'.tr : 'no'.tr,
                ),
                if (user.publicData.gender.name == 'female')
                  UserProfileDetail(
                    icon: Icons.safety_check,
                    label: 'hijab'.tr,
                    value:
                        user.publicData.hijab != null && user.publicData.hijab!
                            ? 'yes'.tr
                            : 'no'.tr,
                  ),
              ],
            ),
            const SizedBox(height: 16),
            UserProfileSection(
              title: 'background'.tr,
              children: [
                UserProfileDetail(
                  icon: Icons.flag,
                  label: 'origin'.tr,
                  value: user.publicData.nationality.name,
                ),
                UserProfileDetail(
                  icon: Icons.location_on,
                  label: 'county'.tr,
                  value: user.publicData.county.translated,
                ),
                UserProfileDetail(
                  icon: Icons.people,
                  label: 'maritalStatus'.tr,
                  value: user.publicData.maritalStatus
                      .translated(user.publicData.gender ?? Gender.male),
                ),
                UserProfileDetail(
                  icon: Icons.child_care,
                  label: 'children'.tr,
                  value: user.publicData.kids.toString(),
                ),
                UserProfileDetail(
                  icon: Icons.school,
                  label: 'education'.tr,
                  value: user.publicData.education.translated,
                ),
                UserProfileDetail(
                  icon: Icons.language,
                  label: 'motherTongue'.tr,
                  value: user.publicData.motherTongue.name,
                ),
                UserProfileDetail(
                  icon: Icons.work,
                  label: 'job'.tr,
                  value: user.publicData.userJobTitle.toString(),
                ),
              ],
            ),
            const SizedBox(height: 16),
            UserProfileDetail(
              icon: Icons.flag,
              label: 'about_partner'.tr,
              value: user.publicData.aboutPartner!,
            ),
            UserProfileDetail(
              icon: Icons.flag,
              label: 'user_bio'.tr,
              value: user.publicData.userBio!,
            ),
            const SizedBox(height: 16),
            UserProfileSection(
              title: 'technical_information'.tr,
              children: [
                UserProfileDetail(
                  icon: Icons.flag,
                  label: 'registration_date'.tr,
                  value: formatDate(
                      user.privateData.userRegDate, [yyyy, '-', mm, '-', dd]),
                ),
                UserProfileDetail(
                  icon: Icons.flag,
                  label: 'last_login'.tr,
                  value: formatDate(
                      user.privateData.userLastLogin, [yyyy, '-', mm, '-', dd]),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'interested_user'.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  for (var element in user.interactionData.receivedLikes)
                    MinimalUserCard(userId: element),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'pending_likes'.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  for (var element in user.interactionData.sentLikes)
                    if (element.status == LikeStatus.pending)
                      MinimalUserCard(userId: element.userId),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'rejected_likes'.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  for (var element in user.interactionData.sentLikes)
                    if (element.status == LikeStatus.rejected)
                      MinimalUserCard(userId: element.userId),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'disabled_likes'.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  for (var element in user.interactionData.sentLikes)
                    if (element.status == LikeStatus.disabled)
                      MinimalUserCard(userId: element.userId),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'passed_matches'.tr,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  for (var element in user.interactionData.pastMatches)
                    MinimalUserCard(userId: element),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        );
      }),
    );
  }
}

class UserProfileSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const UserProfileSection({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final children1 = children.take(children.length ~/ 2).toList();
    final children2 = children.skip(children.length ~/ 2).toList();

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: Column(children: children2)),
              Expanded(child: Column(children: children1)),
            ],
          ),
        ],
      ),
    );
  }
}

class UserProfileDetail extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const UserProfileDetail({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: tPrimaryColor),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SelectableText(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SelectableText(value),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class UserInteractionCard extends StatelessWidget {
  final String title;
  final List<String> userIds;

  const UserInteractionCard({
    super.key,
    required this.title,
    required this.userIds,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              title.tr,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          for (var userId in userIds) MinimalUserCard(userId: userId),
        ],
      ),
    );
  }
}
