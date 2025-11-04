import 'package:get/get.dart';
import '../pages/dashboard/home_view.dart';
import '../pages/login/login_view.dart';
import '../pages/register/register_view.dart';
import '../pages/profile/profile_view.dart';
import '../pages/activity/activity_view.dart';

class AppRoutes {
  static const home = '/home';
  static const login = '/login';
  static const register = '/register';
  static const profile = '/profile';
  static const activity = '/activity';

  static final routes = [
    GetPage(name: home, page: () => const HomeView()),
    GetPage(name: login, page: () => const LoginView()),
    GetPage(name: register, page: () => const RegisterView()),
    GetPage(name: profile, page: () => const ProfileView()),
    GetPage(name: activity, page: () => const ActivityView()),
  ];
}
