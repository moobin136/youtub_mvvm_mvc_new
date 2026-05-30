import 'package:flutter/material.dart';
import 'package:youtub_mvvm_mvc/res/color/colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.isLoading,
  });

  final String text;
  final Function()? onTap;

  final bool? isLoading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.blue,
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFCBD6FF),
              blurRadius: 10,
              offset: Offset(5, 10),
            ),
          ],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: AppColors.WHITE),
          ),
        ),
      ),
    );
  }
}
