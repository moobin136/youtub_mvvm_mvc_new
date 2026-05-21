import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:youtub_mvvm_mvc/res/color/colors.dart';

class Utils {
  static void fieldToNextPage(
      BuildContext context, FocusNode currentFocus, FocusNode nextFocus) {
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static toastMassage(String massage) {
    Fluttertoast.showToast(
        backgroundColor: AppColors.BLACK,
        msg: massage,
        gravity: ToastGravity.BOTTOM);
  }

  static toastMassageCenter(String massage) {
    Fluttertoast.showToast(
        backgroundColor: AppColors.BLACK,
        msg: massage,
        gravity: ToastGravity.CENTER);
  }

  static snackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 800),
      ),
    );
  }
}
