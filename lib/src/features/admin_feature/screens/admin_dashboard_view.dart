import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:zawajj/src/common_widgets/buttons/primary_button.dart';
import 'package:zawajj/src/constants/colors.dart';
import 'package:zawajj/src/features/admin_feature/controller/admin_controller.dart';
import 'package:zawajj/src/features/admin_feature/screens/admin_stats.dart';
import 'package:zawajj/src/repository_/authentication_repository/authentication_repository.dart';
import 'package:zawajj/src/routing/routes.dart';
import 'package:zawajj/src/utils/helper/app_storage.dart';

import 'admin_all_users_screen.dart';
import 'admin_bottom_navigation.dart';
import 'admin_matches_screen.dart';

class AdminDashboardView extends StatelessWidget {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final AdminNavigationController navigationController =
        Get.put(AdminNavigationController());
    Get.put(AdminController());
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LineAwesomeIcons.globe_europe_solid, size: 25),
          onPressed: () {
            showMenu(
              context: context,
              position: const RelativeRect.fromLTRB(
                20.0, // left
                kToolbarHeight + 10.0, // top
                20.0, // right
                0.0, // bottom
              ),
              items: [
                const PopupMenuItem(
                  value: 'en_US',
                  child: Text('English', style: TextStyle(color: Colors.white)),
                ),
                const PopupMenuItem(
                  value: 'sv_SE',
                  child: Text('Svenska', style: TextStyle(color: Colors.white)),
                ),
                const PopupMenuItem(
                  value: 'ar_SA',
                  child: Text('العربية', style: TextStyle(color: Colors.white)),
                ),
              ],
              color: tPrimaryColor,
            ).then((value) {
              if (value != null) {
                StorageService.changeLanguage(value);
              }
            });
          },
        ),
        title: const Text("Admin"),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.person_add,
            ),
            onPressed: () {
              Get.toNamed(AppRoutes.addUser);
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.logout,
            ),
            onPressed: () {
              // Add your sign out logic here
              Get.defaultDialog(
                title: "logout".tr,
                titleStyle: const TextStyle(fontSize: 20),
                content: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  child: Text("logoutConfirmation".tr),
                ),
                confirm: TPrimaryButton(
                  isFullWidth: false,
                  onPressed: () {
                    AuthenticationRepository.to.signOut();
                    Get.offAllNamed('/login');
                  },
                  text: "yes".tr,
                ),
                cancel: SizedBox(
                    width: 100,
                    child: OutlinedButton(
                        onPressed: () => Get.back(), child: Text("no".tr))),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: const AdminBottomNavigation(),
      body: Obx(() => navigationController
          .screens[navigationController.selectedValue.value]),
    );
  }
}

class AdminNavigationController extends GetxController {
  final RxInt selectedValue = 0.obs;

  final List<Widget> screens = [
    const AdminAllUsers(),
    const MatchesScreen(),
    const AdminStats(),
  ];
}
