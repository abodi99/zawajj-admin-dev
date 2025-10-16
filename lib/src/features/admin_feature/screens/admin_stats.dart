import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zawajj/src/features/admin_feature/admin_service.dart';

class AdminStatsController extends GetxController {
  final AdminService _firestoreService = AdminService();

  final deletedUsers = 0.obs;
  final males = 0.obs;
  final females = 0.obs;
  final matches = 0.obs;
  final blockedUsers = 0.obs;
  final totalUsers = 0.obs;
  final pendingMatches = 0.obs;
  final bookedMatches = 0.obs;
  final acceptedMatches = 0.obs;
  final endedMatches = 0.obs;

  Future<void> fetchStatistics() async {
    final stats = await _firestoreService.getStatistics();
    updateStats(stats);
  }

  void updateStats(Map<String, dynamic> stats) {
    deletedUsers.value = stats['deletedUsersCount'] ?? 0;
    males.value = stats['maleCount'] ?? 0;
    females.value = stats['femaleCount'] ?? 0;
    matches.value = stats['matchesCount'] ?? 0;
    blockedUsers.value = stats['blockedUsersCount'] ?? 0;
    totalUsers.value = stats['totalUsersCount'] ?? 0;
    pendingMatches.value = stats['pendingMatchesCount'] ?? 0;
    bookedMatches.value = stats['bookedMatchesCount'] ?? 0;
    acceptedMatches.value = stats['acceptedMatchesCount'] ?? 0;
    endedMatches.value = stats['endedMatchesCount'] ?? 0;
  }
}

class AdminStats extends StatelessWidget {
  const AdminStats({super.key});

  @override
  Widget build(BuildContext context) {
    final AdminStatsController controller = Get.put(AdminStatsController());

    return Scaffold(
      appBar: AppBar(
        title: Text('stats'.tr),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder(
          future: controller.fetchStatistics(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else {
              return Table(
                border: TableBorder.all(),
                children: [
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('metric'.tr,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('value'.tr,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('deletedUsers'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.deletedUsers}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('males'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.males}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('females'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.females}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('matches'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.matches}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('blockedUsers'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.blockedUsers}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('totalUsers'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.totalUsers}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('pendingMatches'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.pendingMatches}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('bookedMatches'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.bookedMatches}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('acceptedMatches'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.acceptedMatches}')),
                    ),
                  ]),
                  TableRow(children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text('endedMatches'.tr),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Obx(() => Text('${controller.endedMatches}')),
                    ),
                  ]),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
