import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/constants/enum.dart';
import 'package:zawajj/src/features/admin_feature/controller/admin_controller.dart';
import 'package:zawajj/src/features/admin_feature/controller/matches_controller.dart';

import 'admin_match.dart';

//
class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AdminMatchesController controller = Get.put(AdminMatchesController());
    final adminController = Get.find<AdminController>();

    return DefaultTabController(
      length: MatchStatus.values.length,
      child: Scaffold(
        appBar: AppBar(
          title: TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            tabs: MatchStatus.values.map((status) {
              return Tab(text: status.translated.split('.').last);
            }).toList(),
          ),
        ),
        body: TabBarView(
          children: MatchStatus.values.map((status) {
            return Obx(() {
              final filteredMatches = controller.matches
                  .where((match) => match.matchStatus == status)
                  .toList();

              if (filteredMatches.isEmpty) {
                return Center(child: Text('noMatchesFound'.tr));
              }

              return ListView.builder(
                itemCount: filteredMatches.length,
                itemBuilder: (context, index) {
                  final match = filteredMatches[index];
                  final user1 = adminController.searchUsers(match.users.first);
                  final user2 = adminController.searchUsers(match.users.last);

                  // Handle deleted users
                  final bool isUser1Deleted = user1 == null;
                  final bool isUser2Deleted = user2 == null;

                  return Card(
                    child: ListTile(
                      selectedColor: tPrimaryColor,
                      textColor: tPrimaryColor,
                      title: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isUser1Deleted
                                      ? '[Deleted User]'
                                      : user1.privateData.fullName,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isUser1Deleted ? Colors.red : null,
                                  ),
                                ),
                                if (!isUser1Deleted)
                                  Row(
                                    children: [
                                      Text(
                                        '${user1.publicData.age}',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          user1.publicData.nationality
                                              .translated,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontSize: 12, color: Colors.grey),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8.0),
                            child: Icon(Icons.compare_arrows,
                                color: tPrimaryColor),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  isUser2Deleted
                                      ? '[Deleted User]'
                                      : user2.privateData.fullName,
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isUser2Deleted ? Colors.red : null,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                                if (!isUser2Deleted)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        '${user2.publicData.age}',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          user2.publicData.nationality
                                              .translated,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontSize: 12, color: Colors.grey),
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                MatchScreen(matchId: match.id),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            });
          }).toList(),
        ),
      ),
    );
  }
}
