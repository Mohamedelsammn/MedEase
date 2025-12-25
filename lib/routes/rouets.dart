// ignore_for_file: constant_identifier_names, prefer_const_constructors
import 'package:get/get.dart';
import 'package:medease/logic/binding/authbinding.dart';
import 'package:medease/logic/binding/main_binding.dart';
import 'package:medease/logic/binding/splash_binding.dart';
import 'package:medease/view/screens/auth/complete_profile_screen.dart';
import 'package:medease/view/screens/auth/forget_screen.dart';
import 'package:medease/view/screens/auth/login_screen.dart';
import 'package:medease/view/screens/auth/signup_screen.dart';
import 'package:medease/view/screens/pages/main_screen.dart';
import 'package:medease/view/screens/pages/location_manually.dart';
import 'package:medease/view/screens/pages/location_screen.dart';
import 'package:medease/view/screens/pages/onbording.dart';
import 'package:medease/view/screens/pages/splash_screen.dart';

class AppRouets {
  static const splash = Routes.Splash_Screen;
  static const forget = Routes.ForgetPassword_Screen;
  static const login = Routes.Login_Screen;
  static const onborder = Routes.Onborder_Screen;
  static const signup = Routes.SignUp_Screen;
  static const complete = Routes.CompleteProfile;
  static const location = Routes.Location_Screen;
  static const manually = Routes.Location_Manually;
  static const main = Routes.MainScreen;

  static final routes = [
    GetPage(
        name: Routes.Splash_Screen,
        page: () => Splash_Screen(),
        binding: SplashBinding()),
    GetPage(
        name: Routes.Login_Screen,
        page: () => Login_Screen(),
        binding: AuthBinding()),
    GetPage(
        name: Routes.SignUp_Screen,
        page: () => SignUp_Screen(),
        binding: AuthBinding()),
    GetPage(
        name: Routes.ForgetPassword_Screen,
        page: () => const ForgetPassword_Screen(),
        binding: AuthBinding()),
    GetPage(
      name: Routes.Onborder_Screen,
      page: () => const Onborder_Screen(),
    ),
    GetPage(
      name: Routes.CompleteProfile,
      page: () => CompleteProfile(),
    ),
    GetPage(
      name: Routes.Location_Screen,
      page: () => Location_Screen(),
    ),
    GetPage(
      name: Routes.Location_Manually,
      page: () => Location_Manually(),
    ),
    GetPage(
        name: Routes.MainScreen,
        page: () => MainScreen(),
        binding: MainBinding()),
  ];
}

class Routes {
  static const Login_Screen = "/login_screen";
  static const ForgetPassword_Screen = "/forget_password_screen";
  static const SignUp_Screen = "/signup_screen";
  static const Splash_Screen = "/splash_screen";
  static const Onborder_Screen = "/onborder_screen";
  static const CompleteProfile = "/complete_profile";
  static const Location_Screen = "/location_screen";
  static const Location_Manually = "/location_manually";
  static const MainScreen = "/main_screen";
  static const Category = "/category";
  static const DoctorPage = "/docotr_page";
}
