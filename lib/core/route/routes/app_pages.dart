import 'package:get/route_manager.dart';
import 'package:pendaftaran_app/core/route/routes/app_routes.dart';
import 'package:pendaftaran_app/modules/Auth/bindings/auth_binding.dart';
import 'package:pendaftaran_app/modules/Auth/views/dashboard_view.dart';
import 'package:pendaftaran_app/modules/Auth/views/login_view.dart';
import 'package:pendaftaran_app/modules/Auth/views/student_list_view.dart';
import 'package:pendaftaran_app/modules/Auth/views/update_view.dart';
import 'package:pendaftaran_app/modules/home/views/home_view.dart';
import 'package:pendaftaran_app/modules/welcome/views/welcome_view.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.welcome,
      page: () => const WelcomeView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: AuthBinding(),
    ),
    
    GetPage(
      name: AppRoutes.profile,
      page: () => const DashboardView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.students,
      page: () => const StudentListView(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.update,
      page: () => UpdateView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.students,
      page: () => const StudentListView(),
      binding: AuthBinding(),
    ),
  ];
}