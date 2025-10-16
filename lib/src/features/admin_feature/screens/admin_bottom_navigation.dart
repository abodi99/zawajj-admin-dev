import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'admin_dashboard_view.dart';

class AdminBottomNavigation extends StatelessWidget {
  const AdminBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    // Use Get.find instead of Get.put to avoid creating a new instance every time the widget is built
    final AdminNavigationController controller =
        Get.find<AdminNavigationController>();

    return Obx(
      () => BottomNavigationBar(
        onTap: (index) {
          controller.selectedValue.value = index;
        },
        currentIndex: controller.selectedValue.value,
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.group), label: 'users'.tr),
          BottomNavigationBarItem(
              icon: const Icon(Icons.favorite), label: 'matches'.tr),
          BottomNavigationBarItem(
              icon: const Icon(Icons.bar_chart), label: 'statistics'.tr),
        ],
      ),
    );
  }
}
