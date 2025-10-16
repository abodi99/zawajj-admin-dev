import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/admin_feature/controller/admin_controller.dart';
import 'package:zawajj/src/features/core_feature/user/models/private_userModel.dart';
import 'package:zawajj/src/features/core_feature/user/models/user_model.dart';
import 'package:zawajj/src/routing/routes.dart';

import 'admin_user_card.dart';
import 'filter_action_button.dart';

class AdminAllUsers extends StatelessWidget {
  const AdminAllUsers({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AdminController());

    final controller = Get.find<AdminController>();
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            tabs: [
              Tab(text: 'tabMembers'.tr),
              Tab(text: 'tabBlocked'.tr),
              Tab(text: 'tabDeleted'.tr),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildUserList(controller.filteredUsers),
            _buildBlockedUsersStream(controller),
            _buildDeletedUsersStream(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildUserList(List<UserModel> users) {
    return Scaffold(
      floatingActionButton: const AdminFilterFloatingActionButton(),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () {
                return ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.adminUserDetails,
                          arguments: (user: user)),
                      child: AdminUserCard(user: user),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBlockedUsersStream(AdminController controller) {
    return StreamBuilder<List<String>>(
      stream: controller
          .getBlockedUsers(), // Assuming you have a stream in your controller
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('noBlockedUsers'.tr));
        } else {
          final users = snapshot.data!;
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final userId = users[index];
              return ListTile(
                title: Text(userId),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text('confirmRemoval'.tr),
                          content:
                              Text('${'confirmRemovalMessage'.tr} $userId?'),
                          actions: [
                            TextButton(
                              child: Text('cancel'.tr),
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                            TextButton(
                              child: Text('yes'.tr),
                              onPressed: () {
                                controller.removeBlockedUser(userId);
                                Navigator.of(context).pop();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              );
            },
          );
        }
      },
    );
  }
}

Widget _buildDeletedUsersStream(AdminController controller) {
  return StreamBuilder<List<PrivateUserData>>(
    stream: controller
        .getAllDeletedUsers(), // Assuming you have a stream in your controller
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(child: CircularProgressIndicator());
      } else if (snapshot.hasError) {
        return Center(child: Text('Error: ${snapshot.error}'));
      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return Center(child: Text('noDeletedUsers'.tr));
      } else {
        final users = snapshot.data!;
        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final userId = users[index];
            return ListTile(
              title: Text(userId.fullName),
              subtitle: Text(userId.personalNumber),
              trailing: IconButton(
                icon: const Icon(Icons.restore),
                onPressed: () {
                  // Call your restore function here
                  // Example: controller.restoreUser(userId);
                },
              ),
            );
          },
        );
      }
    },
  );
}

class MinimalUserCard extends StatelessWidget {
  const MinimalUserCard({
    super.key,
    required this.userId,
  });

  final String userId;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AdminController>();
    final user = controller.users
        .firstWhereOrNull((element) => element.publicData.id == userId);

    if (user == null) {
      return const SizedBox
          .shrink(); // Return an empty widget if user is not found
    }

    return Card(
      child: InkWell(
        onTap: () => Get.toNamed(
          AppRoutes.adminUserDetails,
          arguments: {'user': user},
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(user.privateData.fullName,
                      style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
              Row(
                children: [
                  Text(user.publicData.maritalStatus
                      .translated(user.publicData.gender)),
                  const Spacer(),
                  Text(' ${user.publicData.age.round().toString()}',
                      style: Theme.of(context).textTheme.bodyLarge),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
