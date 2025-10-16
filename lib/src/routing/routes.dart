import 'package:get/get.dart';
import 'package:zawajj/src/features/admin_feature/screens/add_user_screen.dart';
import 'package:zawajj/src/features/admin_feature/screens/admin_dashboard_view.dart';
import 'package:zawajj/src/features/admin_feature/screens/admin_user_details.dart';
import 'package:zawajj/src/features/login/screens/login_screen.dart';
import 'package:zawajj/src/routing/middleware.dart';

class AppRoutes {
  static const String login = '/login';
  static const String adminDashboard = '/adminDashboard';
  static const String adminUserDetails = '/adminUserDetails';
    static const String addUser = '/adduser';
    


  static List<GetPage> routes = [
   

    GetPage(
      name: login,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminDashboardView(),
      middlewares: [AuthMiddleware()],

    ),
    GetPage(
      name: adminUserDetails,
      page: () => AdminUserDetailScreen(
        user: Get.arguments['user'],
      ),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: addUser,
      page: () => const AdminAddUserScreen(),
      middlewares: [AuthMiddleware()],
    ),
    
  ];
}
