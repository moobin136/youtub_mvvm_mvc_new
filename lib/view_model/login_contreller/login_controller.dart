import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:youtub_mvvm_mvc/repository/login_repository.dart';
import 'package:youtub_mvvm_mvc/util/utils.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController(text: 'Email').obs;
  final passwordController = TextEditingController(text: 'Password').obs;
  final passwordFocusNode = FocusNode().obs;
  final emailFocusNode = FocusNode().obs;

  final _api = LoginRepository();

  void logIn(BuildContext context) {
    Map data = {
      'email': emailController.value.text,
      'password': passwordController.value.text
    };
    _api
        .loginApi(data)
        .then(
          (value) {},
        )
        .onError(
          (error, stackTrace) => Utils.snackBar(context, error.toString()),
        );
  }

  @override
  void onClose() {
    emailController();
    passwordController();
    passwordFocusNode();
    passwordFocusNode();
    emailFocusNode();
    super.onClose();
  }
}
