import 'package:get/get.dart';
import 'package:questionnaire/modules/auth/screens/login_screen.dart';
import 'package:questionnaire/modules/auth/screens/register_screen.dart';
import 'package:questionnaire/modules/home/screens/home_screen.dart';
import 'package:questionnaire/modules/questionnaire/screens/questionnaire_screen.dart';
import 'package:questionnaire/modules/profile/screens/profile_screen.dart';
import 'package:questionnaire/app/bindings/login_binding.dart';
import 'package:questionnaire/app/bindings/register_binding.dart';
import 'package:questionnaire/app/bindings/home_binding.dart';
import 'package:questionnaire/app/bindings/profile_binding.dart';

class AppRoutes {
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const questionnaire = '/questionnaire';
  static const profile = '/profile';

  static final routes = [
    GetPage(
      name: login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: register,
      page: () => RegisterScreen(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: home,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: questionnaire,
      page: () => QuestionnaireScreen(),
    ),
    GetPage(
      name: profile,
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
    ),
  ];
}
