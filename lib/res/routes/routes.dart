import 'package:youtub_mvvm_mvc/export.dart';

import '../../view/login_screen.dart';

class AppRoutes {
  static appRoutes() => [
        GetPage(
            name: RoutesName.splash,
            page: () => const SplashScreen(),
            // page: () => const InternetExceptionComp(),
            transitionDuration: const Duration(milliseconds: 2),
            transition: Transition.leftToRight),
        GetPage(
          name: RoutesName.login,
          page: () => const LoginScreen(),
        ),
      ];
}
