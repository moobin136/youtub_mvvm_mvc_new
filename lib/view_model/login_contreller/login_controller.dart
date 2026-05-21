import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  final passwordFocusNode = FocusNode().obs;
  final emailFocusNode = FocusNode().obs;

  @override
  void onClose() {
    emailController;
    passwordController;
    passwordFocusNode;
    emailFocusNode;
    super.onClose();
  }
}
