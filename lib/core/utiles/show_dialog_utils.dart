import 'package:evenly/core/utiles/app_colors.dart';
import 'package:flutter/material.dart';

class ShowDialogUtils {
  static void showLoading({required BuildContext context}){
    showDialog(
      barrierDismissible: false,
      context: context, builder: (context) => AlertDialog(
      title: Row(
        spacing: 4,
        children: [
          Text("loading ."),
          CircularProgressIndicator(
            backgroundColor: AppColors.blueTwoColor,
          ),
        ],
      ),
    ),
    );
  }
  static void pop({required BuildContext context}){
   Navigator.pop(context);
  }
  static void showError({required BuildContext context,required String errorMessage}){
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(errorMessage),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            )
          ],
        );
      },
    );
  }
}