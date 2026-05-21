import 'dart:async';
import 'package:youtub_mvvm_mvc/export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> goToLoginView() async {
    Future.delayed(
        const Duration(seconds: 3),
        () {
          Get.offNamed(RoutesName.login);
        } as FutureOr Function()?);
  }

  @override
  void initState() {
    goToLoginView();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.blue,
      extendBodyBehindAppBar: true,
      body: Center(
        child: Text(
          textAlign: TextAlign.center,
          'Welcome\nTo\nBack',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
