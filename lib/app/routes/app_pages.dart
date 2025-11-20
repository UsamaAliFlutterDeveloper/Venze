

import 'package:get/get.dart';
import 'package:venuze/app/modules/auth/bindings/login_bindings.dart';
import 'package:venuze/app/modules/auth/views/login_view.dart';
import 'package:venuze/app/modules/dashboard/bindings/dashboard_bindings.dart';
import 'package:venuze/app/modules/dashboard/views/dashboard_view.dart';
import 'package:venuze/app/modules/home/bindings/home_bindings.dart';
import 'package:venuze/app/modules/home/views/home_view.dart';
import 'package:venuze/app/modules/splash/bindings/splash_bindings.dart';
import 'package:venuze/app/modules/splash/views/splash_%20view.dart';

import 'app_routes.dart';

class AppPages {
  AppPages._();
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      transition: Transition.fade,
      binding: SplashBindings(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
      transition: Transition.rightToLeft,
      binding: LoginBindings(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardView(),
      transition: Transition.cupertino,
      binding: DashboardBindings(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeView(),
      transition: Transition.rightToLeftWithFade,
      binding: HomeBindings(),
    ),
  ];
}
