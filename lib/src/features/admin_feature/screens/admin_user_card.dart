import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_icons/line_icons.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';
import 'package:zawajj/src/routing/routes.dart';


class AdminUserCard extends StatelessWidget {
  final UserModel user;

  const AdminUserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.adminUserDetails, arguments: {'user': user}),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    LineIcons.user,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    user.privateData.fullName,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: buildLeftColumn(user),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: buildRightColumn(user),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> buildLeftColumn(UserModel user) {
    return [
      Row(
        children: [
          Text(
            user.publicData.nationality.name,
          ),
        ],
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          const Icon(
            LineIcons.mapMarker,
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            user.publicData.county.translated,
          ),
        ],
      ),
      Row(
        children: [
          const Icon(
            Icons.language,
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            user.publicData.motherTongue.name,
          ),
        ],
      ),
      const SizedBox(height: 8),
    ];
  }

  List<Widget> buildRightColumn(UserModel user) {
    return [
      Row(
        children: [
          const Icon(
            LineIcons.birthdayCake,
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            '${user.publicData.age}',
          ),
        ],
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          const Icon(
            LineIcons.heart,
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            user.publicData.maritalStatus.translated(user.publicData.gender),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          Icon(
            user.publicData.gender == Gender.male
                ? LineIcons.mars
                : LineIcons.venus,
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            user.publicData.gender.translated,
          ),
        ],
      ),
    ];
  }
}
